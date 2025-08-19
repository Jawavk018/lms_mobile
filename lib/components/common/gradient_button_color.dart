import 'package:flutter/material.dart';

class AppGradients {
  static const LinearGradient commonGradient = LinearGradient(
    colors: [
      Color(0xFF3C70E8), // #3c70e8
      Color(0xFF62CFF4),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class GradientText extends StatelessWidget {
  const GradientText(
      this.text, {
        required this.gradient,
        this.style,
      });

  final String text;
  final TextStyle? style;
  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: Text(text, style: style),
    );
  }
}