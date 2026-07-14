import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A screen that displays the DMS app icon in various sizes and styles.
/// Use this to screenshot the icon for app store / launcher icon.
/// Navigate to this screen temporarily when you need to capture the icon.
class AppIconGenerator extends StatelessWidget {
  const AppIconGenerator({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(title: const Text('App Icon Preview')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Text(
                'Black & White Icon',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              // Black & White version — 1024x1024 conceptual
              _AppIconWidget(
                size: 200,
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
              const SizedBox(height: 32),
              const Text(
                'Color Icon',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _AppIconWidget(
                size: 200,
                backgroundColor: const Color(0xFF1B4D8E),
                foregroundColor: Colors.white,
              ),
              const SizedBox(height: 32),
              const Text(
                'Dark Mode Icon',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _AppIconWidget(
                size: 200,
                backgroundColor: const Color(0xFF1A1A2E),
                foregroundColor: Colors.white,
              ),
              const SizedBox(height: 32),
              const Text(
                'Smaller Sizes',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _AppIconWidget(
                    size: 96,
                    backgroundColor: const Color(0xFF1B4D8E),
                    foregroundColor: Colors.white,
                  ),
                  const SizedBox(width: 16),
                  _AppIconWidget(
                    size: 72,
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                  ),
                  const SizedBox(width: 16),
                  _AppIconWidget(
                    size: 48,
                    backgroundColor: const Color(0xFF1B4D8E),
                    foregroundColor: Colors.white,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AppIconWidget extends StatelessWidget {
  final double size;
  final Color backgroundColor;
  final Color foregroundColor;

  const _AppIconWidget({
    required this.size,
    required this.backgroundColor,
    required this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final isLight = backgroundColor.computeLuminance() > 0.5;
    final borderColor = isLight ? Colors.black12 : Colors.transparent;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(size * 0.22),
        border: Border.all(color: borderColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.22),
        child: CustomPaint(
          size: Size(size, size),
          painter: _DmsIconPainter(
            backgroundColor: backgroundColor,
            foregroundColor: foregroundColor,
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Graduation cap icon
                Icon(
                  Icons.school_rounded,
                  color: foregroundColor.withValues(alpha: 0.85),
                  size: size * 0.3,
                ),
                SizedBox(height: size * 0.01),
                // DMS text
                Text(
                  'DMS',
                  style: GoogleFonts.poppins(
                    fontSize: size * 0.22,
                    fontWeight: FontWeight.w900,
                    color: foregroundColor,
                    letterSpacing: size * 0.02,
                    height: 1.0,
                  ),
                ),
                // Thin line separator
                Container(
                  width: size * 0.35,
                  height: 1.5,
                  margin: EdgeInsets.only(top: size * 0.02),
                  decoration: BoxDecoration(
                    color: foregroundColor.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
                SizedBox(height: size * 0.015),
                // Subtitle
                Text(
                  'EDUCATION',
                  style: GoogleFonts.poppins(
                    fontSize: size * 0.06,
                    fontWeight: FontWeight.w600,
                    color: foregroundColor.withValues(alpha: 0.6),
                    letterSpacing: size * 0.02,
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

class _DmsIconPainter extends CustomPainter {
  final Color backgroundColor;
  final Color foregroundColor;

  _DmsIconPainter({
    required this.backgroundColor,
    required this.foregroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = foregroundColor.withValues(alpha: 0.04)
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;

    // Draw subtle geometric pattern in background
    // Diagonal lines
    for (double i = -size.width; i < size.width * 2; i += size.width * 0.08) {
      canvas.drawLine(
        Offset(i, 0),
        Offset(i + size.height, size.height),
        paint,
      );
    }

    // Corner accent circles
    final accentPaint = Paint()
      ..color = foregroundColor.withValues(alpha: 0.06)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(size.width * 0.85, size.height * 0.15),
      size.width * 0.12,
      accentPaint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.15, size.height * 0.85),
      size.width * 0.08,
      accentPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
