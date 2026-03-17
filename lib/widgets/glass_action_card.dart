import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'action_button.dart';
import 'glass_card_painter.dart';

class GlassActionCard extends StatelessWidget {
  const GlassActionCard({super.key});

  /// HDFC Help Desk URL
  static final Uri _helpDeskUrl =
      Uri.parse("https://www.hdfcbank.com/personal/need-help"); 

  /// Opens the help desk page
  Future<void> _openHelpDesk() async {
    if (!await launchUrl(_helpDeskUrl, mode: LaunchMode.externalApplication)) {
      throw Exception("Could not launch help desk");
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: GlassCardPainter(),
      child: ClipPath(
        clipper: NotchCardClipper(),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            color: Colors.white.withValues(alpha: 0.04),
            padding: const EdgeInsets.only(
              top: 80,
              left: 24,
              right: 24,
              bottom: 20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Frequently used features & special offers at your fingerprints',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const ActionButton(
                      title: 'SEND MONEY',
                      icon: Icon(
                        Icons.send_rounded,
                        color: Colors.greenAccent,
                        size: 26,
                      ),
                    ),
                    const ActionButton(
                      title: 'PAY BILLS',
                      icon: Icon(
                        Icons.receipt_long_rounded,
                        color: Colors.lightGreenAccent,
                        size: 26,
                      ),
                    ),
                    ActionButton(
                      title: 'PRODUCTS &\nSERVICES',
                      icon: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.orange.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.verified,
                          color: Colors.amberAccent,
                          size: 22,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                Container(
                  height: 1,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        Colors.white.withValues(alpha: 0.4),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                /// Login Button with ripple
                Material(
                  color: Colors.transparent,
                  child: Ink(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(26),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.4),
                        width: 1.2,
                      ),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF264C9E),
                          Color(0xFF132B73),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(26),
                      onTap: () {},
                      child: const SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Login with Fingerprint',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: 8),
                            Icon(
                              Icons.fingerprint,
                              color: Colors.white70,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      'Or, login with mPIN',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                    Text(
                      'Forgot mPIN?',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ],
                ),

                const SizedBox(height: 32),

                Container(
                  height: 1,
                  color: Colors.white.withValues(alpha: 0.2),
                ),

                const SizedBox(height: 16),

                /// Footer links → open HDFC help desk
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    InkWell(
                      onTap: _openHelpDesk,
                      child: const Text(
                        'Maintenance',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),

                    InkWell(
                      onTap: _openHelpDesk,
                      child: const Text(
                        'Reach Us',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),

                    InkWell(
                      onTap: _openHelpDesk,
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(1),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white70,
                                width: 1,
                              ),
                            ),
                            child: const Icon(
                              Icons.more_horiz,
                              color: Colors.white,
                              size: 14,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Text(
                            'More',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}