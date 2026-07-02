import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0A1628),
              Color(0xFF1A2A4A),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ECG Logo
                const ECGLogo(size: 120),

                const SizedBox(height: 80),

                // App name
                const Text(
                  'AI Trac',
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 2,
                  ),
                ),

                const SizedBox(height: 12),

                // Tagline
                const Text(
                  'track.predict.prosper.',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w300,
                    color: Color(0xFF64FFDA),
                    letterSpacing: 4,
                  ),
                ),

                const SizedBox(height: 8),

                // Sub tagline
                const Text(
                  'monitor your finance',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                    letterSpacing: 1,
                  ),
                ),

                const Spacer(),

                // Company brand name
                const Text(
                  'Codex_Forge',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    letterSpacing: 3,
                  ),
                ),

                const SizedBox(height: 24),

                // Get Started button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // Navigate to login
                      Navigator.pushReplacementNamed(
                        context,
                        '/login',
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF64FFDA),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 8,
                    ),
                    child: const Text(
                      'Get Started',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Custom ECG Logo Widget
class ECGLogo extends StatelessWidget {
  final double size;

  const ECGLogo({
    super.key,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        size: Size(size, size),
        painter: ECGLogoPainter(),
      ),
    );
  }
}

// Custom Painter for ECG line
class ECGLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF64FFDA)
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();

    // Starting point
    double startX = size.width * 0.05;
    double startY = size.height * 0.8;

    path.moveTo(startX, startY);

    // Flat line
    path.lineTo(size.width * 0.2, startY);

    // First small bump
    path.quadraticBezierTo(
      size.width * 0.25,
      startY - 20,
      size.width * 0.3,
      startY,
    );

    // Second bump
    path.quadraticBezierTo(
      size.width * 0.35,
      startY + 15,
      size.width * 0.4,
      startY - 10,
    );

    // Big spike up
    path.quadraticBezierTo(
      size.width * 0.43,
      startY - 60,
      size.width * 0.47,
      startY + 10,
    );

    // Sharp down spike
    path.quadraticBezierTo(
      size.width * 0.49,
      startY - 40,
      size.width * 0.52,
      startY - 5,
    );

    // Return to baseline
    path.quadraticBezierTo(
      size.width * 0.6,
      startY - 20,
      size.width * 0.7,
      startY,
    );

    // Ending flat
    path.lineTo(size.width * 0.9, startY);

    // Small upward tick at end
    path.lineTo(size.width * 0.95, startY - 15);

    // Glow effect
    final glowPaint = Paint()
      ..color = const Color(0xFF64FFDA).withOpacity(0.2)
      ..strokeWidth = 12
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(
        BlurStyle.normal,
        8,
      );

    canvas.drawPath(path, glowPaint);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}