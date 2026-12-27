import 'package:dio/dio.dart';

/// Makes [options] safe to send a second time.
///
/// A [FormData] body can only be read once, so re-sending the same instance
/// throws. Uploads need a fresh copy; every other body type can be reused.
RequestOptions prepareForReplay(RequestOptions options) {
  final data = options.data;
  if (data is FormData) {
    options.data = data.clone();
  }
  return options;
}
