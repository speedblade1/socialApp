import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:social_app/main.dart';
import 'package:social_app/screens/login_screen.dart';
import 'package:social_app/screens/profile_screen.dart';
import 'package:social_app/screens/sign_up_screen.dart';
import 'package:social_app/screens/splash_screen.dart';

Finder field(String label) => find.byWidgetPredicate(
  (widget) => widget is TextField && widget.decoration?.labelText == label,
);

Future<void> openLogin(WidgetTester tester) async {
  await tester.pumpWidget(const SocialApp());
  await tester.pump(const Duration(seconds: 3));
  await tester.pumpAndSettle();
}

Future<void> tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Splash replaces itself with login after three seconds', (
    tester,
  ) async {
    await tester.pumpWidget(const SocialApp());
    expect(find.byType(SplashScreen), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 2999));
    expect(find.byType(LoginScreen), findsNothing);
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(SplashScreen, skipOffstage: false), findsNothing);
  });

  testWidgets(
    'Login blocks invalid inputs and reveals the password on demand',
    (tester) async {
      await openLogin(tester);
      await tester.enterText(field('Email Address'), 'invalid-email');
      await tapVisible(tester, find.widgetWithText(FilledButton, 'Login'));
      expect(find.text('Enter a valid email address.'), findsOneWidget);
      expect(find.text('Enter your password.'), findsOneWidget);
      expect(find.byType(ProfileScreen), findsNothing);

      await tester.enterText(field('Email Address'), 'demo@socialapp.example');
      await tester.enterText(field('Password'), 'demopass');
      expect(tester.widget<TextField>(field('Password')).obscureText, isTrue);
      await tapVisible(tester, find.byTooltip('Show password'));
      expect(tester.widget<TextField>(field('Password')).obscureText, isFalse);
      await tapVisible(tester, find.widgetWithText(FilledButton, 'Login'));
      expect(find.text('Alex Morgan'), findsOneWidget);
      expect(find.text('+1 (202) 555-0147'), findsOneWidget);
    },
  );

  testWidgets(
    'Sign-up validates phone and confirmation and passes profile data',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await openLogin(tester);
      await tapVisible(tester, find.text('Sign Up'));
      expect(find.byType(SignUpScreen), findsOneWidget);
      await tester.enterText(field('Full Name'), 'Rana Khalil');
      await tester.enterText(field('Email Address'), 'rana@example.com');
      await tester.enterText(field('Phone Number'), 'abc');
      await tester.enterText(field('Password'), 'my-password');
      await tester.enterText(field('Confirm Password'), 'different');
      await tapVisible(
        tester,
        find.widgetWithText(FilledButton, 'Create Account'),
      );
      expect(find.textContaining('Enter a valid phone number'), findsOneWidget);
      expect(find.text('Passwords do not match.'), findsOneWidget);
      expect(find.byType(ProfileScreen), findsNothing);

      await tester.enterText(field('Phone Number'), '+970 599 000 000');
      await tester.enterText(field('Confirm Password'), 'my-password');
      await tapVisible(
        tester,
        find.widgetWithText(FilledButton, 'Create Account'),
      );
      expect(find.text('Rana Khalil'), findsOneWidget);
      expect(find.text('rana@example.com'), findsOneWidget);
      expect(find.text('+970 599 000 000'), findsOneWidget);
      await tapVisible(tester, find.byTooltip('Change profile picture'));
      await tapVisible(tester, find.text('Use initials'));
      expect(find.text('RK'), findsOneWidget);

      await tapVisible(tester, find.byTooltip('Profile settings'));
      await tapVisible(tester, find.text('Sign out'));
      expect(find.byType(LoginScreen), findsOneWidget);
      await tester.enterText(field('Email Address'), 'rana@example.com');
      await tester.enterText(field('Password'), 'my-password');
      await tapVisible(tester, find.widgetWithText(FilledButton, 'Login'));
      expect(find.text('Rana Khalil'), findsOneWidget);
      expect(find.text('+970 599 000 000'), findsOneWidget);
    },
  );
}
