import 'package:flutter/material.dart';

abstract final class SocialColors {
  static const background = Color(0xFFF7F9FC);
  static const ink = Color(0xFF15212B);
  static const muted = Color(0xFF4F626C);
  static const border = Color(0xFFDCE4E8);
  static const deepGreen = Color(0xFF163C35);
  static const green = Color(0xFF237055);
  static const brandAccent = Color(0xFF43866F);
  static const mint = Color(0xFFB8DCD0);
}

class SocialPage extends StatelessWidget {
  const SocialPage({super.key, required this.child, this.waveHeight = 106});

  final Widget child;
  final double waveHeight;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const ColoredBox(color: SocialColors.background),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: waveHeight,
            child: IgnorePointer(
              child: CustomPaint(painter: _WavePainter(waveHeight > 150)),
            ),
          ),
          SafeArea(child: child),
        ],
      ),
    );
  }
}

class FormLayout extends StatelessWidget {
  const FormLayout({super.key, required this.child, this.topPadding = 22});

  final Widget child;
  final double topPadding;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsets.fromLTRB(22, topPadding, 22, 64),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: child,
        ),
      ),
    );
  }
}

class ScreenHeading extends StatelessWidget {
  const ScreenHeading(this.title, this.subtitle, {super.key});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium
              ?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.8),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(color: SocialColors.muted, fontSize: 15),
        ),
      ],
    );
  }
}

class SocialField extends StatelessWidget {
  const SocialField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
    required this.validator,
    this.keyboardType,
    this.autofillHints,
    this.obscure = false,
    this.onToggleVisibility,
    this.onSubmit,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final FormFieldValidator<String> validator;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;
  final bool obscure;
  final VoidCallback? onToggleVisibility;
  final VoidCallback? onSubmit;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: const BorderSide(color: SocialColors.border),
    );
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      autofillHints: autofillHints,
      obscureText: obscure,
      autocorrect: onToggleVisibility == null,
      enableSuggestions: onToggleVisibility == null,
      textInputAction: onSubmit == null
          ? TextInputAction.next
          : TextInputAction.done,
      textCapitalization: keyboardType == TextInputType.name
          ? TextCapitalization.words
          : TextCapitalization.none,
      onFieldSubmitted: onSubmit == null ? null : (_) => onSubmit!(),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: SocialColors.muted),
        filled: true,
        fillColor: const Color(0xCCFFFFFF),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 16,
        ),
        prefixIcon: Icon(icon, color: SocialColors.deepGreen, size: 22),
        enabledBorder: border,
        border: border,
        focusedBorder: border.copyWith(
          borderSide: const BorderSide(color: SocialColors.green, width: 1.5),
        ),
        errorMaxLines: 2,
        suffixIcon: onToggleVisibility == null
            ? null
            : IconButton(
                tooltip: obscure
                    ? 'Show ${label.toLowerCase()}'
                    : 'Hide ${label.toLowerCase()}',
                onPressed: onToggleVisibility,
                icon: Icon(
                  obscure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
              ),
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton(
    this.label, {
    super.key,
    required this.onPressed,
    this.arrow = false,
  });

  final String label;
  final VoidCallback onPressed;
  final bool arrow;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFF3B8A6D), Color(0xFF21684F)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x23237055),
            blurRadius: 9,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(child: Text(label, textAlign: TextAlign.center)),
            if (arrow) ...[
              const SizedBox(width: 11),
              const Icon(Icons.arrow_forward_rounded, size: 19),
            ],
          ],
        ),
      ),
    );
  }
}

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      image: true,
      label: 'SocialApp logo',
      child: CustomPaint(
        size: Size(width, width * 0.73),
        painter: const _BrandPainter(),
      ),
    );
  }
}

class _BrandPainter extends CustomPainter {
  const _BrandPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 140, size.height / 100);
    final paint = Paint();
    final leftBody = Path()
      ..moveTo(40, 47)
      ..cubicTo(22, 41, 11, 51, 11, 65)
      ..lineTo(11, 76)
      ..quadraticBezierTo(19, 78, 34, 76)
      ..lineTo(34, 63)
      ..quadraticBezierTo(34, 54, 40, 47)
      ..close();
    final rightBody = Path()
      ..moveTo(98, 45)
      ..cubicTo(111, 40, 124, 47, 126, 57)
      ..quadraticBezierTo(116, 66, 107, 69)
      ..lineTo(106, 61)
      ..quadraticBezierTo(104, 52, 98, 45)
      ..close();
    paint.color = const Color(0xFF398167);
    canvas.drawPath(leftBody, paint);
    canvas.drawPath(rightBody, paint);
    canvas.drawCircle(const Offset(30, 30), 11.5, paint);
    canvas.drawCircle(const Offset(110, 28), 11.5, paint);
    paint.color = const Color(0xFF246B54);
    canvas.drawCircle(const Offset(69, 15), 15.5, paint);
    final centerBody = Path()
      ..moveTo(68, 35)
      ..cubicTo(85, 35, 101, 47, 101, 64)
      ..lineTo(101, 72)
      ..cubicTo(79, 82, 57, 86, 40, 83)
      ..lineTo(40, 65)
      ..cubicTo(40, 47, 52, 35, 68, 35)
      ..close();
    canvas.drawPath(centerBody, paint);

    final swoosh = Path()
      ..moveTo(3, 71)
      ..cubicTo(-3, 89, 20, 95, 52, 88)
      ..cubicTo(100, 79, 147, 49, 135, 30)
      ..cubicTo(156, 48, 113, 86, 59, 97)
      ..cubicTo(21, 105, -8, 101, 3, 71)
      ..close();
    paint.shader = const LinearGradient(
      colors: [Color(0xFF4A987D), Color(0xFF91C6B3)],
    ).createShader(const Rect.fromLTWH(0, 0, 140, 100));
    canvas.drawPath(swoosh, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _BrandPainter oldDelegate) => false;
}

class _WavePainter extends CustomPainter {
  const _WavePainter(this.strong);

  final bool strong;

  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width;
    final height = size.height;
    final first = Path()
      ..moveTo(0, height * 0.18)
      ..cubicTo(
        width * 0.28,
        height * 0.13,
        width * 0.54,
        height * 0.72,
        width,
        height * 0.74,
      )
      ..lineTo(width, height)
      ..lineTo(0, height)
      ..close();
    final second = Path()
      ..moveTo(0, height * (strong ? 0.72 : 0.99))
      ..cubicTo(
        width * 0.34,
        height * 0.56,
        width * 0.62,
        height * 0.73,
        width,
        0,
      )
      ..lineTo(width, height)
      ..lineTo(0, height)
      ..close();
    canvas.drawPath(first, Paint()..color = const Color(0x5287C2AD));
    canvas.drawPath(
      second,
      Paint()
        ..color = strong ? const Color(0x6581BCA7) : const Color(0x468AC2AE),
    );
  }

  @override
  bool shouldRepaint(covariant _WavePainter oldDelegate) =>
      strong != oldDelegate.strong;
}
