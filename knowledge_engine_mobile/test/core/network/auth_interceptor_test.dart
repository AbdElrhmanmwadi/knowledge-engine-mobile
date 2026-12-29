import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:knowledge_engine_mobile/core/network/auth_interceptor.dart';
import 'package:knowledge_engine_mobile/core/network/dio_client.dart';
import 'package:knowledge_engine_mobile/core/network/retry_interceptor.dart';

import '../../support/fakes.dart';

void main() {
  late MemoryTokenStorage storage;
  late FakeAdapter adapter;
  late int expired;

  Dio build(ResponseBody Function() refreshReply) {
    storage = MemoryTokenStorage();
    expired = 0;
    adapter = FakeAdapter((options) {
      if (options.path == '/auth/refresh') return refreshReply();
      return options.headers['Authorization'] == 'Bearer new'
          ? jsonReply(200, {'ok': true})
          : jsonReply(401, {'detail': 'Token has expired'});
    });
    final dio = Dio(BaseOptions(baseUrl: 'http://test'))
      ..httpClientAdapter = adapter;
    dio.interceptors.add(
      AuthInterceptor(dioProvider: () => dio, tokenStorage: storage)
        ..onSessionExpired = () => expired++,
    );
    return dio;
  }

  ResponseBody renewed() =>
      jsonReply(200, {'access_token': 'new', 'refresh_token': 'refresh-2'});

  test('refreshes once for parallel requests and stores the new pair',
      () async {
    final dio = build(renewed);
    final replies = await Future.wait([
      for (var i = 0; i < 3; i++) dio.get<dynamic>('/data/$i'),
    ]);
    expect(replies.map((r) => r.statusCode), everyElement(200));
    expect(adapter.paths.where((p) => p == '/auth/refresh'), hasLength(1));
    expect(storage.refresh, 'refresh-2');
  });

  test('an upload is sent again in full after a refresh', () async {
    final dio = build(renewed);
    final reply = await dio.post<dynamic>(
      '/upload',
      data: FormData.fromMap({
        'file': MultipartFile.fromBytes(List.filled(500, 1), filename: 'a.txt'),
      }),
    );
    expect(reply.statusCode, 200);
    expect(adapter.bodySizes.first, greaterThan(500));
    expect(adapter.bodySizes.last, adapter.bodySizes.first);
  });

  for (final status in [400, 401, 403, 422]) {
    test('refresh rejected with $status ends the session', () async {
      final dio = build(() => jsonReply(status, {'detail': 'x'}));
      await expectLater(dio.get<dynamic>('/data'), throwsA(isA<DioException>()));
      expect(storage.refresh, isNull);
      expect(expired, 1);
    });
  }

  for (final status in [429, 500, 503]) {
    test('temporary refresh failure $status keeps the session', () async {
      final dio = build(() => jsonReply(status, {'detail': 'x'}));
      await expectLater(dio.get<dynamic>('/data'), throwsA(isA<DioException>()));
      expect(storage.refresh, 'refresh-1');
      expect(expired, 0);
    });
  }

  test('an unexpected 200 page keeps the session', () async {
    final dio = build(() => jsonReply(200, {'portal': 'sign in to wifi'}));
    await expectLater(dio.get<dynamic>('/data'), throwsA(isA<DioException>()));
    expect(storage.refresh, 'refresh-1');
  });

  test('an upload survives a connection retry', () async {
    var failures = 1;
    final adapter = FakeAdapter((options) {
      if (failures-- > 0) {
        throw DioException.connectionError(
          requestOptions: options,
          reason: 'reset',
        );
      }
      return jsonReply(200, {'ok': true});
    });
    final dio = Dio(BaseOptions(baseUrl: 'http://test'))
      ..httpClientAdapter = adapter;
    dio.interceptors.add(
      RetryInterceptor(
        dioProvider: () => dio,
        baseDelay: const Duration(milliseconds: 1),
      ),
    );
    final reply = await dio.post<dynamic>(
      '/upload',
      data: FormData.fromMap({
        'file': MultipartFile.fromBytes([1, 2, 3], filename: 'a.txt'),
      }),
    );
    expect(reply.statusCode, 200);
  });

  test('credentials are masked in logs', () {
    final text = redactSecrets({
      'Authorization': 'Bearer secret-a',
      'email': 'a@b.c',
      'nested': [
        {'refresh_token': 'secret-b', 'password': 'secret-c'},
      ],
    }).toString();
    expect(text, isNot(contains('secret')));
    expect(text, contains('a@b.c'));
  });
}
