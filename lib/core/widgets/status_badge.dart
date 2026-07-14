import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class StatusBadge extends StatelessWidget {
  final String label;
  final Color color;
  final double fontSize;
  final EdgeInsetsGeometry? padding;

  const StatusBadge({
    super.key,
    required this.label,
    required this.color,
    this.fontSize = 11,
    this.padding,
  });

  factory StatusBadge.attendance(String status) {
    Color badgeColor;
    switch (status) {
      case 'Present':
        badgeColor = AppColors.present;
        break;
      case 'Absent':
        badgeColor = AppColors.absent;
        break;
      case 'Late':
        badgeColor = AppColors.late;
        break;
      case 'Half Day':
        badgeColor = AppColors.halfDay;
        break;
      default:
        badgeColor = AppColors.textSecondary;
    }
    return StatusBadge(label: status, color: badgeColor);
  }

  factory StatusBadge.fee(String status) {
    Color badgeColor;
    switch (status) {
      case 'Paid':
        badgeColor = AppColors.paid;
        break;
      case 'Pending':
        badgeColor = AppColors.pending;
        break;
      case 'Overdue':
        badgeColor = AppColors.overdue;
        break;
      case 'Partial':
        badgeColor = AppColors.partial;
        break;
      default:
        badgeColor = AppColors.textSecondary;
    }
    return StatusBadge(label: status, color: badgeColor);
  }

  factory StatusBadge.priority(String priority) {
    Color badgeColor;
    switch (priority) {
      case 'Urgent':
        badgeColor = AppColors.error;
        break;
      case 'Important':
        badgeColor = AppColors.warning;
        break;
      case 'Normal':
        badgeColor = AppColors.info;
        break;
      default:
        badgeColor = AppColors.textSecondary;
    }
    return StatusBadge(label: priority, color: badgeColor);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ??
          const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
          width: 0.5,
        ),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
