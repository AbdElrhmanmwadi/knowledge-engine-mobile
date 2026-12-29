import 'package:flutter_test/flutter_test.dart';
import 'package:knowledge_engine_mobile/core/network/api_exception.dart';
import 'package:knowledge_engine_mobile/core/network/user_friendly_error.dart';

void main() {
  group('ApiException.fromResponse', () {
    test('extracts the "message" field when present', () {
      final ex = ApiException.fromResponse(
        statusCode: 400,
        responseData: {'message': 'Bad input', 'code': 'INVALID'},
      );
      expect(ex.message, 'Bad input');
      expect(ex.code, 'INVALID');
    });

    test('falls back to the "error" field', () {
      final ex = ApiException.fromResponse(
        statusCode: 401,
        responseData: {'error': 'Unauthorized'},
      );
      expect(ex.message, 'Unauthorized');
    });

    test('falls back to the "detail" field (FastAPI style)', () {
      final ex = ApiException.fromResponse(
        statusCode: 422,
        responseData: {'detail': 'Validation failed'},
      );
      expect(ex.message, 'Validation failed');
    });

    test('uses a raw string body directly', () {
      final ex = ApiException.fromResponse(
        statusCode: 500,
        responseData: 'Internal Server Error',
      );
      expect(ex.message, 'Internal Server Error');
    });

    test('defaults code to the status code when none is provided', () {
      final ex = ApiException.fromResponse(
        statusCode: 503,
        responseData: {'message': 'Unavailable'},
      );
      expect(ex.code, '503');
    });

    test('produces a generic message for an unexpected body shape', () {
      final ex = ApiException.fromResponse(
        statusCode: 418,
        responseData: 42,
      );
      expect(ex.message, contains('418'));
    });
  });

  group('ApiException.fromResponse with unusual bodies', () {
    ApiException parse(dynamic data) =>
        ApiException.fromResponse(statusCode: 422, responseData: data);

    test('joins FastAPI validation messages', () {
      final error = parse(<String, dynamic>{
        'detail': [
          {'loc': ['body', 'limit'], 'msg': 'too small', 'type': 'x'},
          {'loc': ['body', 'text'], 'msg': 'required', 'type': 'y'},
        ],
      });
      expect(error.message, 'too small\nrequired');
      expect(error.code, '422');
    });

    test('never throws on unexpected field types', () {
      expect(parse(<String, dynamic>{'message': 5, 'code': 7}).code, '7');
      expect(parse(<String, dynamic>{'detail': null}).message, contains('422'));
      expect(
        parse(<String, dynamic>{'message': null, 'detail': 'why'}).message,
        'why',
      );
    });

    test('a refused request shows the reason the server gave', () {
      String shown(dynamic data) => UserFriendlyError.message(
            ApiException.fromResponse(statusCode: 400, responseData: data),
          );
      expect(shown(<String, dynamic>{'message': 'The file is empty.'}),
          'The file is empty.');
      expect(shown(<String, dynamic>{'signal': 'file_process_failed'}),
          'That request looks invalid. Please check and try again.');
    });
  });
}
