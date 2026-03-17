import 'dart:ui';
import 'package:flutter/material.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  const GlassCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: ConcaveClipper(),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(40),
          ),
          child: child,
        ),
      ),
    );
  }
}

class ConcaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    double notchRadius = 60;
    double centerX = size.width / 2;

    path.moveTo(0, 40); // Top left corner radius start
    path.quadraticBezierTo(0, 0, 40, 0); // Top left corner
    
    // Line to the start of the notch
    path.lineTo(centerX - notchRadius, 0);
    
    // Concave arc (notch)
    path.arcToPoint(
      Offset(centerX + notchRadius, 0),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    );
    
    path.lineTo(size.width - 40, 0); // Line to top right corner
    path.quadraticBezierTo(size.width, 0, size.width, 40); // Top right corner
    
    path.lineTo(size.width, size.height - 40); // Line to bottom right
    path.quadraticBezierTo(size.width, size.height, size.width - 40, size.height); // Bottom right
    
    path.lineTo(40, size.height); // Line to bottom left
    path.quadraticBezierTo(0, size.height, 0, size.height - 40); // Bottom left
    
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
