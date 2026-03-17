import 'package:flutter/material.dart';

class NotchCardClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    return getNotchPath(size);
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class GlassCardPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    canvas.drawPath(getNotchPath(size), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

Path getNotchPath(Size size) {
  final path = Path();

  final w = size.width;
  final h = size.height;
  final center = w / 2;

  const holeRadius = 65.0;

  path.moveTo(0, 30);
  path.quadraticBezierTo(0, 0, 30, 0);

  path.lineTo(center - holeRadius - 20, 0);

  path.cubicTo(
    center - holeRadius,
    0,
    center - holeRadius + 10,
    holeRadius - 10,
    center,
    holeRadius - 10,
  );

  path.cubicTo(
    center + holeRadius - 10,
    holeRadius - 10,
    center + holeRadius,
    0,
    center + holeRadius + 20,
    0,
  );

  path.lineTo(w - 30, 0);

  path.quadraticBezierTo(w, 0, w, 30);

  path.lineTo(w, h - 30);

  path.quadraticBezierTo(w, h, w - 30, h);

  path.lineTo(30, h);

  path.quadraticBezierTo(0, h, 0, h - 30);

  path.close();

  return path;
}