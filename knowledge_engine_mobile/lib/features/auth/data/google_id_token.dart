import 'package:google_sign_in/google_sign_in.dart';

import '../../../core/config/app_config.dart';
import 'models/auth_failure.dart';

Future<void>? _initialized;

/// Opens the Google account picker and returns an ID token for the backend.
///
/// Returns null when the user closes the picker. Throws [AuthFailure] when
/// Google sign-in fails.
Future<String?> requestGoogleIdToken() async {
  final google = GoogleSignIn.instance;
  try {
    await (_initialized ??= google.initialize(
      serverClientId: AppConfig.googleServerClientId,
    ));
    final account = await google.authenticate();
    final idToken = account.authentication.idToken;
    if (idToken == null) {
      throw const AuthFailure(message: 'Google did not return an ID token');
    }
    return idToken;
  } on GoogleSignInException catch (error) {
    if (error.code == GoogleSignInExceptionCode.canceled) return null;
    throw AuthFailure(message: error.description ?? 'Google sign-in failed');
  }
}
