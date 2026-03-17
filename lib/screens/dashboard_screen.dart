import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../widgets/top_bar.dart';
import '../widgets/glass_action_card.dart';
import '../widgets/scan_button.dart';
import '../screens/scanner_screen.dart';
import '../services/auth_service.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _isAuthReady = false;

  @override
  void initState() {
    super.initState();
    _initializeAuth();
  }

  Future<void> _initializeAuth() async {
    await AuthService.initAuth();
    setState(() => _isAuthReady = true);
  }

  void _startScan() async {
    if (!_isAuthReady) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Initializing authentication...")),
      );
      return;
    }

    final status = await Permission.camera.request();

    if (!mounted) return;

    if (status.isGranted) {
      showDialog(
        context: context,
        builder: (_) => const QRScannerDialog(),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Camera permission required")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF030A1C),
              Color(0xFF00123D),
              Color(0xFF001540),
            ],
          ),
        ),
        child: Stack(
          children: [
            const Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: TopBar(),
            ),

            Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.bottomCenter,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 85),
                    child: GlassActionCard(),
                  ),
                  Positioned(
                    top: 0,
                    child: ScanButton(
                      onPressed: _startScan,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}