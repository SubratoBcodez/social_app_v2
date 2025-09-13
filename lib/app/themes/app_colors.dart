
import 'package:flutter/material.dart';

class AppColors {

  static const Color primary =Color(0xFF000000);// Color(0xFFC0FF00); //Color(0xFF3A9677);
  static const Color green = Color(0xFF37C43B);
  static const Color red = Color(0xFFD92942);
  static const Color primary2 = Color(0xFF9ACD32);
  static const Color yellow = Color(0xFFFFFF00);
  static const Color white = Colors.white;
  static const Color grey = Color(0xFF666666);
}


class GradientBorderPainter extends CustomPainter {
  final Gradient gradient;
  final double strokeWidth;

  GradientBorderPainter({required this.gradient, this.strokeWidth = 2.0});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final radius = size.width / 2;
    canvas.drawCircle(Offset(radius, radius), radius - strokeWidth / 2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}