import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../user_profile.dart';
import '../validation.dart';
import '../widgets/social_ui.dart';
import 'profile_screen.dart';
import 'sign_up_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static const demoProfile = UserProfile(
    name: 'Alex Morgan',
    email: 'demo@socialapp.example',
    phone: '+1 (202) 555-0147',
  );

  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _profiles = <String, UserProfile>{demoProfile.email: demoProfile};
  bool _hidePassword = true;
  bool _rememberEmail = false;
  bool _submitted = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    setState(() => _submitted = true);
    if (!_form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    final email = _email.text.trim();
    final profile =
        _profiles[email.toLowerCase()] ??
        UserProfile(name: email.split('@').first, email: email, phone: '');

    _password.clear();
    if (!_rememberEmail) _email.clear();
    setState(() {
      _hidePassword = true;
      _submitted = false;
    });
    await _openProfile(profile);
  }

  Future<void> _signUp() async {
    FocusScope.of(context).unfocus();
    final email = _email.text.trim();
    final profile = await Navigator.of(context).push<UserProfile>(
      MaterialPageRoute<UserProfile>(
        builder: (_) => SignUpScreen(
          initialEmail: validateEmail(email) == null ? email : '',
          emailExists: (email) => _profiles.containsKey(email.toLowerCase()),
        ),
      ),
    );
    if (!mounted || profile == null) return;
    _profiles[profile.email.toLowerCase()] = profile;
    _form.currentState!.reset();
    _email.text = _rememberEmail ? profile.email : '';
    _password.clear();
    setState(() {
      _hidePassword = true;
      _submitted = false;
    });
    await _openProfile(profile);
  }

  Future<void> _openProfile(UserProfile profile) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute<void>(builder: (_) => ProfileScreen(profile: profile)),
    );
  }

  Future<void> _showDemoMessage(String title, String message) {
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SocialPage(
      child: FormLayout(
        topPadding: 42,
        child: AutofillGroup(
          child: Form(
            key: _form,
            autovalidateMode: _submitted
                ? AutovalidateMode.onUserInteraction
                : AutovalidateMode.disabled,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(child: BrandMark(width: 120)),
                const SizedBox(height: 21),
                const ScreenHeading('Welcome Back!', 'Sign in to your account'),
                const SizedBox(height: 27),
                SocialField(
                  controller: _email,
                  label: 'Email Address',
                  icon: Icons.mail_outline_rounded,
                  validator: validateEmail,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email],
                ),
                const SizedBox(height: 12),
                SocialField(
                  controller: _password,
                  label: 'Password',
                  icon: Icons.lock_outline_rounded,
                  validator: validatePassword,
                  obscure: _hidePassword,
                  onToggleVisibility: () =>
                      setState(() => _hidePassword = !_hidePassword),
                  onSubmit: _login,
                ),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    MergeSemantics(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Checkbox(
                            value: _rememberEmail,
                            onChanged: (value) =>
                                setState(() => _rememberEmail = value!),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => setState(
                              () => _rememberEmail = !_rememberEmail,
                            ),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(vertical: 12),
                              child: Text('Remember me'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () => _showDemoMessage(
                        'Forgot password?',
                        'Password recovery requires an account service. This demo accepts any non-empty password.',
                      ),
                      child: const Text('Forgot Password?'),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                PrimaryButton('Login', onPressed: _login, arrow: true),
                const SizedBox(height: 19),
                const Row(
                  children: [
                    Expanded(child: Divider(color: SocialColors.border)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'Or continue with',
                        style: TextStyle(color: SocialColors.muted),
                      ),
                    ),
                    Expanded(child: Divider(color: SocialColors.border)),
                  ],
                ),
                const SizedBox(height: 11),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _provider(
                      'Google',
                      const CustomPaint(
                        size: Size.square(24),
                        painter: _GoogleMark(),
                      ),
                    ),
                    const SizedBox(width: 12),
                    _provider(
                      'Facebook',
                      const Icon(
                        Icons.facebook,
                        color: Color(0xFF0866FF),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 12),
                    _provider(
                      'Apple',
                      const Icon(Icons.apple, color: Colors.black, size: 28),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text("Don't have an account?"),
                    TextButton(
                      onPressed: _signUp,
                      child: const Text('Sign Up'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _provider(String name, Widget icon) {
    return Material(
      color: const Color(0xCCFFFFFF),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: const BorderSide(color: SocialColors.border),
      ),
      child: IconButton(
        tooltip: 'Continue with $name',
        onPressed: () => _showDemoMessage(
          '$name sign-in',
          'Use email to sign in or create an account in this local demo.',
        ),
        constraints: const BoxConstraints(minWidth: 68, minHeight: 54),
        icon: icon,
      ),
    );
  }
}

class _GoogleMark extends CustomPainter {
  const _GoogleMark();

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Rect.fromCircle(
      center: size.center(Offset.zero),
      radius: size.width * 0.36,
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.2;
    void arc(Color color, double start, double sweep) {
      paint.color = color;
      canvas.drawArc(
        bounds,
        start * math.pi / 180,
        sweep * math.pi / 180,
        false,
        paint,
      );
    }

    arc(const Color(0xFF4285F4), -7, 58);
    arc(const Color(0xFF34A853), 49, 96);
    arc(const Color(0xFFFBBC05), 143, 68);
    arc(const Color(0xFFEA4335), 209, 107);
    paint.color = const Color(0xFF4285F4);
    canvas.drawLine(
      Offset(size.width * 0.52, size.height * 0.48),
      Offset(size.width * 0.94, size.height * 0.48),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _GoogleMark oldDelegate) => false;
}
