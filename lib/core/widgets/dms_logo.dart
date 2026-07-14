import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

/// A professional DMS logo widget rendered entirely in code.
/// Supports black & white mode, custom size, and color variations.
class DmsLogo extends StatelessWidget {
  final double size;
  final bool blackAndWhite;
  final bool showTagline;
  final Color? overrideColor;

  const DmsLogo({
    super.key,
    this.size = 80,
    this.blackAndWhite = false,
    this.showTagline = false,
    this.overrideColor,
  });

  Color get _primaryColor =>
      overrideColor ?? (blackAndWhite ? Colors.black : AppColors.primary);

  Color get _accentColor =>
      blackAndWhite ? Colors.black54 : AppColors.secondary;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Icon container
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: blackAndWhite
                ? Colors.black
                : null,
            gradient: blackAndWhite
                ? null
                : const LinearGradient(
                    colors: [
                      AppColors.primary,
                      AppColors.primaryDark,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
            borderRadius: BorderRadius.circular(size * 0.22),
            boxShadow: [
              BoxShadow(
                color: _primaryColor.withValues(alpha: 0.3),
                blurRadius: size * 0.15,
                offset: Offset(0, size * 0.05),
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Background pattern — subtle grid lines
              CustomPaint(
                size: Size(size, size),
                painter: _LogoPatternPainter(
                  color: Colors.white.withValues(alpha: 0.08),
                  borderRadius: size * 0.22,
                ),
              ),
              // Main text
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Book/cap icon at top
                  Icon(
                    Icons.school_rounded,
                    color: Colors.white.withValues(alpha: 0.9),
                    size: size * 0.28,
                  ),
                  SizedBox(height: size * 0.02),
                  // DMS text
                  Text(
                    'DMS',
                    style: GoogleFonts.poppins(
                      fontSize: size * 0.28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: size * 0.03,
                      height: 1.0,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (showTagline) ...[
          SizedBox(height: size * 0.15),
          Text(
            'Data Management System',
            style: GoogleFonts.poppins(
              fontSize: size * 0.15,
              fontWeight: FontWeight.w600,
              color: _primaryColor,
              letterSpacing: 0.5,
            ),
          ),
          SizedBox(height: size * 0.03),
          Text(
            'Simplifying Education Management',
            style: GoogleFonts.poppins(
              fontSize: size * 0.1,
              fontWeight: FontWeight.w400,
              color: _accentColor,
            ),
          ),
        ],
      ],
    );
  }
}

/// Minimal version — just the icon, no text below. Good for AppBar, small spaces.
class DmsLogoMini extends StatelessWidget {
  final double size;
  final bool blackAndWhite;

  const DmsLogoMini({
    super.key,
    this.size = 40,
    this.blackAndWhite = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: blackAndWhite ? Colors.black : AppColors.primary,
        borderRadius: BorderRadius.circular(size * 0.22),
      ),
      alignment: Alignment.center,
      child: Text(
        'D',
        style: GoogleFonts.poppins(
          fontSize: size * 0.5,
          fontWeight: FontWeight.w800,
          color: Colors.white,
          height: 1.2,
        ),
      ),
    );
  }
}

/// Text-only logo — "DMS" in styled text. Good for headers.
class DmsLogoText extends StatelessWidget {
  final double fontSize;
  final bool blackAndWhite;

  const DmsLogoText({
    super.key,
    this.fontSize = 28,
    this.blackAndWhite = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        DmsLogoMini(size: fontSize * 1.3, blackAndWhite: blackAndWhite),
        SizedBox(width: fontSize * 0.3),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'DMS',
              style: GoogleFonts.poppins(
                fontSize: fontSize,
                fontWeight: FontWeight.w800,
                color: blackAndWhite ? Colors.black : AppColors.primary,
                letterSpacing: 1.5,
                height: 1.1,
              ),
            ),
            Text(
              'Data Management System',
              style: GoogleFonts.poppins(
                fontSize: fontSize * 0.32,
                fontWeight: FontWeight.w500,
                color: blackAndWhite ? Colors.black54 : AppColors.textSecondary,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _LogoPatternPainter extends CustomPainter {
  final Color color;
  final double borderRadius;

  _LogoPatternPainter({required this.color, required this.borderRadius});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    final path = Path();
    // Horizontal lines
    for (double y = size.height * 0.3; y < size.height * 0.7; y += size.height * 0.1) {
      path.moveTo(size.width * 0.15, y);
      path.lineTo(size.width * 0.85, y);
    }

    canvas.clipRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Radius.circular(borderRadius),
      ),
    );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
