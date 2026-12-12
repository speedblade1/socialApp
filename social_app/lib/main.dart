import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'screens/splash_screen.dart';
import 'widgets/social_ui.dart';

void main() => runApp(const SocialApp());

class SocialApp extends StatelessWidget {
  const SocialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SocialApp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: SocialColors.green,
          primary: SocialColors.green,
          surface: SocialColors.background,
        ),
        scaffoldBackgroundColor: SocialColors.background,
        textTheme: ThemeData.light().textTheme.apply(
          bodyColor: SocialColors.ink,
          displayColor: SocialColors.ink,
        ),
      ),
      builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.dark.copyWith(
          statusBarColor: Colors.transparent,
          systemNavigationBarColor: Colors.transparent,
          systemNavigationBarIconBrightness: Brightness.dark,
        ),
        child: child!,
      ),
      home: const SplashScreen(),
    );
  }
}
