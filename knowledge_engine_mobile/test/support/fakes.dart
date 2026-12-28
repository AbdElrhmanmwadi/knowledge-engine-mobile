import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:knowledge_engine_mobile/core/auth/auth_token_storage.dart';

class MemoryTokenStorage implements AuthTokenStorage {
  String? access = 'old';
  String? refresh = 'refresh-1';

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    access = accessToken;
    refresh = refreshToken;
  }

  @override
  Future<String?> readAccessToken() async => access;

  @override
  Future<String?> readRefreshToken() async => refresh;

  @override
  Future<bool> hasSession() async => refresh != null;

  @override
  Future<void> clear() async {
    access = null;
    refresh = null;
  }
}

/// Answers every request through [handler] and records what was sent.
class FakeAdapter implements HttpClientAdapter {
  FakeAdapter(this.handler);

  final FutureOr<ResponseBody> Function(RequestOptions options) handler;
  final List<String> paths = [];
  final List<int> bodySizes = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    var size = 0;
    if (requestStream != null) {
      await for (final chunk in requestStream) {
        size += chunk.length;
      }
    }
    paths.add(options.path);
    bodySizes.add(size);
    return handler(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody jsonReply(int status, Object body) => ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );

/// The recorder and the player have no implementation on the test machine.
void ignoreAudioPlugins() {
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  for (final channel in const [
    'com.llfbandit.record/messages',
    'xyz.luan/audioplayers',
    'xyz.luan/audioplayers.global',
  ]) {
    messenger.setMockMethodCallHandler(MethodChannel(channel), (_) async => null);
  }
}
