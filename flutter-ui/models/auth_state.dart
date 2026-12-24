import 'package:flutter/foundation.dart';

enum AuthProviderType { guest, email, google }

class MoviraUser {
  const MoviraUser({
    required this.name,
    required this.email,
    required this.provider,
  });

  final String name;
  final String email;
  final AuthProviderType provider;

  bool get isGuest => provider == AuthProviderType.guest;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return 'G';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  static const MoviraUser guest = MoviraUser(
    name: 'Guest Explorer',
    email: 'Browsing basic content',
    provider: AuthProviderType.guest,
  );
}

/// Pure validation helpers shared across Login, Sign Up, Forgot Password & Reset.
class MoviraAuthValidator {
  MoviraAuthValidator._();

  static final RegExp _emailRegex = RegExp(
    r'^[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$',
  );

  static String? validateName(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return 'Please enter your full name.';
    if (trimmed.length < 2) return 'Name must be at least 2 characters long.';
    return null;
  }

  static String? validateEmail(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return 'Please enter your email address.';
    if (!_emailRegex.hasMatch(trimmed)) {
      return 'Enter a valid email address (e.g. aria@movira.app).';
    }
    return null;
  }

  static String? validatePassword(String value, {bool requireStrong = false}) {
    if (value.isEmpty) return 'Please enter your password.';
    if (value.length < 8) return 'Password must be at least 8 characters.';
    if (requireStrong) {
      if (!RegExp(r'[A-Z]').hasMatch(value)) {
        return 'Include at least one uppercase letter.';
      }
      if (!RegExp(r'[0-9]').hasMatch(value)) {
        return 'Include at least one number.';
      }
    }
    return null;
  }

  static String? validateConfirmPassword(String password, String confirm) {
    if (confirm.isEmpty) return 'Please confirm your password.';
    if (password != confirm) return 'Passwords do not match.';
    return null;
  }

  static String? validateOtp(String code) {
    final clean = code.replaceAll(RegExp(r'\D'), '');
    if (clean.length != 6) return 'Enter all 6 digits of your verification code.';
    return null;
  }

  /// Returns a 0..4 password strength score.
  static int passwordStrength(String value) {
    if (value.isEmpty) return 0;
    var score = 0;
    if (value.length >= 8) score++;
    if (RegExp(r'[A-Z]').hasMatch(value)) score++;
    if (RegExp(r'[0-9]').hasMatch(value)) score++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(value)) score++;
    return score;
  }
}

/// Lightweight local auth state controller.
/// Replace simulated delays/OTP checks with Firebase Auth or Supabase Auth when ready.
class MoviraAuthController extends ChangeNotifier {
  MoviraUser _user = MoviraUser.guest;
  bool _authenticated = false;
  bool _isGuestMode = false;

  static const String demoOtpCode = '123456';

  MoviraUser get user => _user;
  bool get isAuthenticated => _authenticated;
  bool get isGuestMode => _isGuestMode;

  Future<String?> signInWithEmail({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 550));
    final emailErr = MoviraAuthValidator.validateEmail(email);
    if (emailErr != null) return emailErr;
    final passErr = MoviraAuthValidator.validatePassword(password);
    if (passErr != null) return passErr;

    final derivedName = email.split('@').first.replaceAll(RegExp(r'[._\-]'), ' ');
    _user = MoviraUser(
      name: derivedName
          .split(' ')
          .where((w) => w.isNotEmpty)
          .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
          .join(' '),
      email: email.trim(),
      provider: AuthProviderType.email,
    );
    _authenticated = true;
    _isGuestMode = false;
    notifyListeners();
    return null;
  }

  Future<String?> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 550));
    final nameErr = MoviraAuthValidator.validateName(name);
    if (nameErr != null) return nameErr;
    final emailErr = MoviraAuthValidator.validateEmail(email);
    if (emailErr != null) return emailErr;
    final passErr = MoviraAuthValidator.validatePassword(password, requireStrong: true);
    if (passErr != null) return passErr;
    return null; // Caller proceeds to OTP verification
  }

  void completeSignUpVerification({
    required String name,
    required String email,
  }) {
    _user = MoviraUser(
      name: name.trim(),
      email: email.trim(),
      provider: AuthProviderType.email,
    );
    _authenticated = true;
    _isGuestMode = false;
    notifyListeners();
  }

  Future<String?> verifyOtp(String code) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    final err = MoviraAuthValidator.validateOtp(code);
    if (err != null) return err;
    if (code.trim() != demoOtpCode) {
      return 'Invalid verification code. Try demo code 123456.';
    }
    return null;
  }

  Future<String?> signInWithGoogle({
    String name = 'Aria Kapoor',
    String email = 'aria.kapoor@gmail.com',
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 650));
    _user = MoviraUser(
      name: name,
      email: email,
      provider: AuthProviderType.google,
    );
    _authenticated = true;
    _isGuestMode = false;
    notifyListeners();
    return null;
  }

  void continueAsGuest() {
    _user = MoviraUser.guest;
    _authenticated = false;
    _isGuestMode = true;
    notifyListeners();
  }

  void signOut() {
    _user = MoviraUser.guest;
    _authenticated = false;
    _isGuestMode = false;
    notifyListeners();
  }
}
