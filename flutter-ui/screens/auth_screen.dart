import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/auth_state.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';

enum MoviraAuthMode { login, signup, forgot, otp, resetPassword }

enum _OtpPurpose { signup, passwordReset }

/// Complete MOVIRA Authentication flow:
/// Login, Sign Up, Forgot Password, 6-Digit OTP Verification, Reset Password,
/// Google Sign-In, and Guest browsing option.
class MoviraAuthScreen extends StatefulWidget {
  const MoviraAuthScreen({
    super.key,
    required this.authController,
    required this.onAuthenticated,
    required this.onExploreAsGuest,
    this.initialMode = MoviraAuthMode.login,
  });

  final MoviraAuthController authController;
  final VoidCallback onAuthenticated;
  final VoidCallback onExploreAsGuest;
  final MoviraAuthMode initialMode;

  @override
  State<MoviraAuthScreen> createState() => _MoviraAuthScreenState();
}

class _MoviraAuthScreenState extends State<MoviraAuthScreen> {
  late MoviraAuthMode _mode = widget.initialMode;
  _OtpPurpose _otpPurpose = _OtpPurpose.signup;

  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  final List<TextEditingController> _otpCtrls =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _otpNodes = List.generate(6, (_) => FocusNode());

  bool _hidePass = true;
  bool _hideConfirm = true;
  bool _rememberMe = true;
  bool _acceptTerms = true;
  bool _busy = false;

  String? _bannerError;
  String? _bannerSuccess;
  String? _nameErr;
  String? _emailErr;
  String? _passErr;
  String? _confirmErr;

  int _resendSec = 0;
  Timer? _resendTimer;

  @override
  void dispose() {
    _resendTimer?.cancel();
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    for (final c in _otpCtrls) {
      c.dispose();
    }
    for (final n in _otpNodes) {
      n.dispose();
    }
    super.dispose();
  }

  void _clearErrors() {
    setState(() {
      _bannerError = null;
      _bannerSuccess = null;
      _nameErr = null;
      _emailErr = null;
      _passErr = null;
      _confirmErr = null;
    });
  }

  void _switchMode(MoviraAuthMode mode) {
    _clearErrors();
    setState(() => _mode = mode);
  }

  void _startResendCountdown() {
    _resendTimer?.cancel();
    setState(() => _resendSec = 30);
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      if (_resendSec <= 1) {
        t.cancel();
        setState(() => _resendSec = 0);
      } else {
        setState(() => _resendSec--);
      }
    });
  }

  Future<void> _submitLogin() async {
    _clearErrors();
    final emailErr = MoviraAuthValidator.validateEmail(_emailCtrl.text);
    final passErr = MoviraAuthValidator.validatePassword(_passCtrl.text);
    if (emailErr != null || passErr != null) {
      setState(() {
        _emailErr = emailErr;
        _passErr = passErr;
        _bannerError = emailErr ?? passErr;
      });
      return;
    }

    setState(() => _busy = true);
    final err = await widget.authController.signInWithEmail(
      email: _emailCtrl.text,
      password: _passCtrl.text,
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (err != null) {
      setState(() => _bannerError = err);
      return;
    }
    widget.onAuthenticated();
  }

  Future<void> _submitSignUp() async {
    _clearErrors();
    final nameErr = MoviraAuthValidator.validateName(_nameCtrl.text);
    final emailErr = MoviraAuthValidator.validateEmail(_emailCtrl.text);
    final passErr =
        MoviraAuthValidator.validatePassword(_passCtrl.text, requireStrong: true);
    final confirmErr =
        MoviraAuthValidator.validateConfirmPassword(_passCtrl.text, _confirmCtrl.text);
    if (nameErr != null || emailErr != null || passErr != null || confirmErr != null) {
      setState(() {
        _nameErr = nameErr;
        _emailErr = emailErr;
        _passErr = passErr;
        _confirmErr = confirmErr;
        _bannerError = nameErr ?? emailErr ?? passErr ?? confirmErr;
      });
      return;
    }
    if (!_acceptTerms) {
      setState(() => _bannerError = 'Please accept the Terms & Privacy Policy.');
      return;
    }

    setState(() => _busy = true);
    final err = await widget.authController.signUpWithEmail(
      name: _nameCtrl.text,
      email: _emailCtrl.text,
      password: _passCtrl.text,
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (err != null) {
      setState(() => _bannerError = err);
      return;
    }

    _otpPurpose = _OtpPurpose.signup;
    _startResendCountdown();
    setState(() {
      _mode = MoviraAuthMode.otp;
      _bannerSuccess = 'Verification code sent! Use demo code 123456.';
    });
  }

  Future<void> _submitForgot() async {
    _clearErrors();
    final emailErr = MoviraAuthValidator.validateEmail(_emailCtrl.text);
    if (emailErr != null) {
      setState(() {
        _emailErr = emailErr;
        _bannerError = emailErr;
      });
      return;
    }

    setState(() => _busy = true);
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (!mounted) return;
    _otpPurpose = _OtpPurpose.passwordReset;
    _startResendCountdown();
    setState(() {
      _busy = false;
      _mode = MoviraAuthMode.otp;
      _bannerSuccess = 'Reset OTP sent to ${_emailCtrl.text.trim()} (demo: 123456).';
    });
  }

  Future<void> _submitOtp() async {
    _clearErrors();
    final code = _otpCtrls.map((c) => c.text).join();
    setState(() => _busy = true);
    final err = await widget.authController.verifyOtp(code);
    if (!mounted) return;
    setState(() => _busy = false);
    if (err != null) {
      setState(() => _bannerError = err);
      return;
    }

    if (_otpPurpose == _OtpPurpose.signup) {
      widget.authController.completeSignUpVerification(
        name: _nameCtrl.text,
        email: _emailCtrl.text,
      );
      widget.onAuthenticated();
    } else {
      setState(() {
        _mode = MoviraAuthMode.resetPassword;
        _passCtrl.clear();
        _confirmCtrl.clear();
        _bannerSuccess = 'OTP verified! Create your new password below.';
      });
    }
  }

  Future<void> _submitResetPassword() async {
    _clearErrors();
    final passErr =
        MoviraAuthValidator.validatePassword(_passCtrl.text, requireStrong: true);
    final confirmErr =
        MoviraAuthValidator.validateConfirmPassword(_passCtrl.text, _confirmCtrl.text);
    if (passErr != null || confirmErr != null) {
      setState(() {
        _passErr = passErr;
        _confirmErr = confirmErr;
        _bannerError = passErr ?? confirmErr;
      });
      return;
    }
    setState(() => _busy = true);
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (!mounted) return;
    setState(() {
      _busy = false;
      _mode = MoviraAuthMode.login;
      _bannerSuccess = 'Password updated successfully. Sign in to continue.';
    });
  }

  Future<void> _handleGoogleSignIn() async {
    _clearErrors();
    setState(() => _busy = true);
    await widget.authController.signInWithGoogle();
    if (!mounted) return;
    setState(() => _busy = false);
    widget.onAuthenticated();
  }

  @override
  Widget build(BuildContext context) {
    final strength = MoviraAuthValidator.passwordStrength(_passCtrl.text);
    return Scaffold(
      backgroundColor: MoviraColors.pureWhite,
      body: Column(
        children: [
          // Branded Gradient Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
              22,
              MediaQuery.of(context).padding.top + 18,
              22,
              26,
            ),
            decoration: const BoxDecoration(
              gradient: MoviraColors.heroGradient,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(34)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const MoviraEmblem(size: 40),
                    const SizedBox(width: 10),
                    const Text(
                      'MOVIRA',
                      style: TextStyle(
                        fontFamily: 'Cinzel',
                        fontSize: 18,
                        letterSpacing: 3,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        widget.authController.continueAsGuest();
                        widget.onExploreAsGuest();
                      },
                      child: const Text(
                        'Guest',
                        style: TextStyle(
                          color: Color(0xFFFDE68A),
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  switch (_mode) {
                    MoviraAuthMode.login => 'Welcome Back',
                    MoviraAuthMode.signup => 'Create Your Account',
                    MoviraAuthMode.forgot => 'Reset Password',
                    MoviraAuthMode.otp => 'Verify OTP Code',
                    MoviraAuthMode.resetPassword => 'New Password',
                  },
                  style: const TextStyle(
                    fontFamily: 'Cinzel',
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  switch (_mode) {
                    MoviraAuthMode.login =>
                      'Sign in to save dances, track streaks & unlock full lessons.',
                    MoviraAuthMode.signup =>
                      'Begin your journey through folk dances around the world.',
                    MoviraAuthMode.forgot =>
                      'Enter your registered email to receive a 6-digit code.',
                    MoviraAuthMode.otp =>
                      'Enter the 6-digit code sent to ${_emailCtrl.text.isEmpty ? "your email" : _emailCtrl.text.trim()}.',
                    MoviraAuthMode.resetPassword =>
                      'Choose a strong password to protect your account.',
                  },
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),

          // Scrollable Form Area
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
              children: [
                if (_mode == MoviraAuthMode.login || _mode == MoviraAuthMode.signup)
                  Container(
                    padding: const EdgeInsets.all(4),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: MoviraColors.softLavender,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        _segmentTab('Sign In', _mode == MoviraAuthMode.login,
                            () => _switchMode(MoviraAuthMode.login)),
                        _segmentTab('Sign Up', _mode == MoviraAuthMode.signup,
                            () => _switchMode(MoviraAuthMode.signup)),
                      ],
                    ),
                  ),

                if (_bannerError != null) _alertBanner(_bannerError!, isError: true),
                if (_bannerSuccess != null)
                  _alertBanner(_bannerSuccess!, isError: false),

                if (_mode == MoviraAuthMode.signup) ...[
                  _fieldLabel('Full Name'),
                  _textInput(
                    controller: _nameCtrl,
                    hint: 'Aria Kapoor',
                    icon: Icons.person_outline_rounded,
                    errorText: _nameErr,
                  ),
                  const SizedBox(height: 12),
                ],

                if (_mode != MoviraAuthMode.otp &&
                    _mode != MoviraAuthMode.resetPassword) ...[
                  _fieldLabel('Email Address'),
                  _textInput(
                    controller: _emailCtrl,
                    hint: 'aria@movira.app',
                    icon: Icons.mail_outline_rounded,
                    keyboardType: TextInputType.emailAddress,
                    errorText: _emailErr,
                  ),
                  const SizedBox(height: 12),
                ],

                if (_mode == MoviraAuthMode.login ||
                    _mode == MoviraAuthMode.signup ||
                    _mode == MoviraAuthMode.resetPassword) ...[
                  _fieldLabel(_mode == MoviraAuthMode.resetPassword
                      ? 'New Password'
                      : 'Password'),
                  _textInput(
                    controller: _passCtrl,
                    hint: 'Minimum 8 characters',
                    icon: Icons.lock_outline_rounded,
                    obscureText: _hidePass,
                    errorText: _passErr,
                    onChanged: (_) => setState(() {}),
                    suffix: IconButton(
                      onPressed: () => setState(() => _hidePass = !_hidePass),
                      icon: Icon(
                        _hidePass
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: MoviraColors.muted,
                        size: 20,
                      ),
                    ),
                  ),
                  if (_mode != MoviraAuthMode.login && _passCtrl.text.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    _StrengthMeter(score: strength),
                  ],
                  const SizedBox(height: 10),
                ],

                if (_mode == MoviraAuthMode.signup ||
                    _mode == MoviraAuthMode.resetPassword) ...[
                  _fieldLabel('Confirm Password'),
                  _textInput(
                    controller: _confirmCtrl,
                    hint: 'Re-enter your password',
                    icon: Icons.lock_reset_rounded,
                    obscureText: _hideConfirm,
                    errorText: _confirmErr,
                    suffix: IconButton(
                      onPressed: () =>
                          setState(() => _hideConfirm = !_hideConfirm),
                      icon: Icon(
                        _hideConfirm
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: MoviraColors.muted,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],

                if (_mode == MoviraAuthMode.login)
                  Row(
                    children: [
                      Checkbox(
                        value: _rememberMe,
                        onChanged: (v) =>
                            setState(() => _rememberMe = v ?? true),
                        activeColor: MoviraColors.imperialViolet,
                      ),
                      const Text(
                        'Remember me',
                        style: TextStyle(fontSize: 12.5, color: MoviraColors.muted),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () => _switchMode(MoviraAuthMode.forgot),
                        child: const Text(
                          'Forgot Password?',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: MoviraColors.imperialViolet,
                          ),
                        ),
                      ),
                    ],
                  ),

                if (_mode == MoviraAuthMode.signup)
                  CheckboxListTile(
                    value: _acceptTerms,
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    activeColor: MoviraColors.imperialViolet,
                    onChanged: (v) => setState(() => _acceptTerms = v ?? false),
                    title: const Text(
                      'I agree to the Movira Terms & Privacy Policy',
                      style: TextStyle(fontSize: 12, color: MoviraColors.muted),
                    ),
                  ),

                if (_mode == MoviraAuthMode.otp) ...[
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(6, (i) {
                      return SizedBox(
                        width: 48,
                        height: 56,
                        child: TextField(
                          controller: _otpCtrls[i],
                          focusNode: _otpNodes[i],
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(1),
                          ],
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: MoviraColors.deepPurple,
                          ),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: MoviraColors.surfaceTint,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: const BorderSide(
                                color: MoviraColors.lavenderBorder,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: const BorderSide(
                                color: MoviraColors.imperialViolet,
                                width: 2,
                              ),
                            ),
                          ),
                          onChanged: (val) {
                            if (val.isNotEmpty && i < 5) {
                              _otpNodes[i + 1].requestFocus();
                            } else if (val.isEmpty && i > 0) {
                              _otpNodes[i - 1].requestFocus();
                            }
                          },
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Demo OTP: 123456',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: MoviraColors.muted,
                        ),
                      ),
                      TextButton(
                        onPressed: _resendSec > 0
                            ? null
                            : () {
                                _startResendCountdown();
                                setState(() => _bannerSuccess =
                                    'A new OTP code has been sent (123456).');
                              },
                        child: Text(
                          _resendSec > 0
                              ? 'Resend in ${_resendSec}s'
                              : 'Resend OTP',
                        ),
                      ),
                    ],
                  ),
                ],

                const SizedBox(height: 14),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: MoviraColors.accentGradient,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: MoviraColors.imperialViolet.withValues(alpha: 0.36),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: FilledButton(
                    onPressed: _busy
                        ? null
                        : switch (_mode) {
                            MoviraAuthMode.login => _submitLogin,
                            MoviraAuthMode.signup => _submitSignUp,
                            MoviraAuthMode.forgot => _submitForgot,
                            MoviraAuthMode.otp => _submitOtp,
                            MoviraAuthMode.resetPassword => _submitResetPassword,
                          },
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: _busy
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.4,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            switch (_mode) {
                              MoviraAuthMode.login => 'Sign In',
                              MoviraAuthMode.signup => 'Create Account & Verify',
                              MoviraAuthMode.forgot => 'Send OTP Code',
                              MoviraAuthMode.otp => 'Verify & Continue',
                              MoviraAuthMode.resetPassword => 'Update Password',
                            },
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                  ),
                ),

                if (_mode == MoviraAuthMode.login ||
                    _mode == MoviraAuthMode.signup) ...[
                  const SizedBox(height: 16),
                  const Row(
                    children: [
                      Expanded(child: Divider(color: MoviraColors.lavenderBorder)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          'or continue with',
                          style: TextStyle(fontSize: 12, color: MoviraColors.muted),
                        ),
                      ),
                      Expanded(child: Divider(color: MoviraColors.lavenderBorder)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  OutlinedButton.icon(
                    onPressed: _busy ? null : _handleGoogleSignIn,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      side: const BorderSide(color: MoviraColors.lavenderBorder),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    icon: const Icon(Icons.g_mobiledata_rounded,
                        size: 26, color: MoviraColors.deepPurple),
                    label: const Text(
                      'Continue with Google',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: MoviraColors.deepPurple,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () {
                      widget.authController.continueAsGuest();
                      widget.onExploreAsGuest();
                    },
                    child: const Text(
                      'Explore basic content without an account →',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: MoviraColors.imperialViolet,
                      ),
                    ),
                  ),
                ] else ...[
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => _switchMode(MoviraAuthMode.login),
                    child: const Text('← Back to Sign In'),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _segmentTab(String label, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: MoviraColors.deepPurple.withValues(alpha: 0.08),
                      blurRadius: 10,
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 13,
                color: active ? MoviraColors.deepPurple : MoviraColors.muted,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _alertBanner(String message, {required bool isError}) {
    final bg = isError ? const Color(0xFFFFF1F2) : const Color(0xFFECFDF5);
    final border = isError ? const Color(0xFFFECDD3) : const Color(0xFFA7F3D0);
    final fg = isError ? const Color(0xFFBE123C) : const Color(0xFF047857);
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isError ? Icons.error_outline_rounded : Icons.check_circle_outline_rounded,
            size: 18,
            color: fg,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: fg),
            ),
          ),
        ],
      ),
    );
  }

  Widget _fieldLabel(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: MoviraColors.deepPurple,
          ),
        ),
      );

  Widget _textInput({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscureText = false,
    TextInputType? keyboardType,
    String? errorText,
    Widget? suffix,
    ValueChanged<String>? onChanged,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hint,
        errorText: errorText,
        prefixIcon: Icon(icon, color: MoviraColors.imperialViolet, size: 20),
        suffixIcon: suffix,
        filled: true,
        fillColor: MoviraColors.surfaceTint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: MoviraColors.lavenderBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: MoviraColors.lavenderBorder),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFE11D48)),
        ),
      ),
    );
  }
}

class _StrengthMeter extends StatelessWidget {
  const _StrengthMeter({required this.score});
  final int score;

  @override
  Widget build(BuildContext context) {
    final labels = ['', 'Weak', 'Fair', 'Good', 'Strong'];
    final colors = [
      MoviraColors.lavenderBorder,
      const Color(0xFFE11D48),
      const Color(0xFFD97706),
      MoviraColors.brightViolet,
      const Color(0xFF059669),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(4, (i) {
            return Expanded(
              child: Container(
                height: 4,
                margin: EdgeInsets.only(right: i < 3 ? 5 : 0),
                decoration: BoxDecoration(
                  color: i < score ? colors[score] : MoviraColors.lavenderBorder,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 4),
        Text(
          'Strength: ${labels[score]}',
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: colors[score],
          ),
        ),
      ],
    );
  }
}
