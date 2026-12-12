import 'package:flutter/material.dart';

import '../user_profile.dart';
import '../validation.dart';
import '../widgets/social_ui.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({
    super.key,
    required this.initialEmail,
    required this.emailExists,
  });

  final String initialEmail;
  final bool Function(String) emailExists;

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _confirmation = TextEditingController();
  late final TextEditingController _email;
  bool _hidePassword = true;
  bool _hideConfirmation = true;
  bool _submitted = false;

  @override
  void initState() {
    super.initState();
    _email = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _password.dispose();
    _confirmation.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    final email = (value ?? '').trim();
    return validateEmail(email) ??
        (widget.emailExists(email)
            ? 'This email already has an account in this session.'
            : null);
  }

  void _createAccount() {
    setState(() => _submitted = true);
    if (!_form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    Navigator.of(context).pop(
      UserProfile(
        name: _name.text.trim(),
        email: _email.text.trim(),
        phone: _phone.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SocialPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 9),
              child: BackButton(
                color: SocialColors.deepGreen,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ),
          Expanded(
            child: FormLayout(
              topPadding: 12,
              child: Form(
                key: _form,
                autovalidateMode: _submitted
                    ? AutovalidateMode.onUserInteraction
                    : AutovalidateMode.disabled,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const ScreenHeading(
                      'Create Account',
                      'Fill in the details to get started',
                    ),
                    const SizedBox(height: 30),
                    SocialField(
                      controller: _name,
                      label: 'Full Name',
                      icon: Icons.person_outline_rounded,
                      validator: (value) =>
                          requiredField(value, 'your full name'),
                      keyboardType: TextInputType.name,
                    ),
                    const SizedBox(height: 13),
                    SocialField(
                      controller: _email,
                      label: 'Email Address',
                      icon: Icons.mail_outline_rounded,
                      validator: _validateEmail,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 13),
                    SocialField(
                      controller: _phone,
                      label: 'Phone Number',
                      icon: Icons.call_outlined,
                      validator: validatePhone,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 13),
                    SocialField(
                      controller: _password,
                      label: 'Password',
                      icon: Icons.lock_outline_rounded,
                      validator: validatePassword,
                      obscure: _hidePassword,
                      onToggleVisibility: () =>
                          setState(() => _hidePassword = !_hidePassword),
                    ),
                    const SizedBox(height: 13),
                    SocialField(
                      controller: _confirmation,
                      label: 'Confirm Password',
                      icon: Icons.lock_outline_rounded,
                      validator: (value) =>
                          confirmPassword(value, _password.text),
                      obscure: _hideConfirmation,
                      onToggleVisibility: () => setState(
                        () => _hideConfirmation = !_hideConfirmation,
                      ),
                      onSubmit: _createAccount,
                    ),
                    const SizedBox(height: 27),
                    PrimaryButton('Create Account', onPressed: _createAccount),
                    const SizedBox(height: 13),
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        const Text('Already have an account?'),
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('Login'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
