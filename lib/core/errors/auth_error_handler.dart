import 'package:firebase_auth/firebase_auth.dart';

class AuthErrorHandler {
  static String handle(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'Invalid email address';

      case 'user-not-found':
        return 'No account found with this email';

      case 'wrong-password':
      case 'invalid-credential':
        return 'Invalid email or password';

      case 'email-already-in-use':
        return 'This email is already registered';

      case 'weak-password':
        return 'Password must be stronger';

      case 'user-disabled':
        return 'This account has been disabled';

      case 'too-many-requests':
        return 'Too many attempts. Please try again later';

      case 'network-request-failed':
        return 'Check your internet connection';

      case 'requires-recent-login':
        return 'Please log in again to perform this action';

      case 'invalid-verification-code':
        return 'Invalid verification code';

      case 'expired-action-code':
        return 'This link has expired';

      case 'user-token-expired':
        return 'Your session has expired. Please log in again';

      case 'operation-not-allowed':
        return 'This authentication method is not enabled';

      default:
        return 'Authentication failed. Please try again';
    }
  }
}
