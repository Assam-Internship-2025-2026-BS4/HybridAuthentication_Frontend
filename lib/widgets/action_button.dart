import 'package:flutter/material.dart';

class ActionButton extends StatelessWidget {
  final String title;
  final Widget icon;

  const ActionButton({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF2A3A6A),
            Color(0xFF13153B),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6B48FF).withValues(alpha: 0.3),
            blurRadius: 15,
            spreadRadius: -5,
          ),
        ],
        border: Border.all(
          color: const Color(0xFFA58CFF).withValues(alpha: 0.5),
          width: 1.5,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            child: icon,
          ),
          const SizedBox(height: 4),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
