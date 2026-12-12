import 'dart:async';

import 'package:flutter/material.dart';

import '../widgets/social_ui.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SocialPage(
      waveHeight: 190,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const BrandMark(width: 209),
            const SizedBox(height: 14),
            Text.rich(
              const TextSpan(
                text: 'Social',
                children: [
                  TextSpan(
                    text: 'App',
                    style: TextStyle(color: SocialColors.brandAccent),
                  ),
                ],
              ),
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -1.5,
                color: SocialColors.deepGreen,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Connect · Share · Belong',
              style: TextStyle(color: SocialColors.muted, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
