import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import 'profile_avatar.dart';
import 'status_badge.dart';

class StudentListTile extends StatelessWidget {
  final String name;
  final String className;
  final String profileImage;
  final String status;
  final String? subtitle;
  final VoidCallback? onTap;
  final Widget? trailing;

  const StudentListTile({
    super.key,
    required this.name,
    required this.className,
    required this.profileImage,
    this.status = 'Active',
    this.subtitle,
    this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            ProfileAvatar(
              imageUrl: profileImage,
              name: name,
              radius: 22,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: AppTextStyles.bodyBold,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle ?? className,
                    style: AppTextStyles.caption,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            trailing ??
                StatusBadge(
                  label: status,
                  color: status == 'Active'
                      ? AppColors.success
                      : AppColors.error,
                ),
          ],
        ),
      ),
    );
  }
}
