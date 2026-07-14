import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

class ProfileAvatar extends StatelessWidget {
  final String imageUrl;
  final String name;
  final double radius;
  final Color? borderColor;
  final double borderWidth;
  final VoidCallback? onTap;

  const ProfileAvatar({
    super.key,
    required this.imageUrl,
    required this.name,
    this.radius = 24,
    this.borderColor,
    this.borderWidth = 0,
    this.onTap,
  });

  String get _initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    if (name.length >= 2) {
      return name.substring(0, 2).toUpperCase();
    }
    return name.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final avatar = CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.primary.withValues(alpha: 0.1),
      child: ClipOval(
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          width: radius * 2,
          height: radius * 2,
          fit: BoxFit.cover,
          placeholder: (context, url) => Shimmer.fromColors(
            baseColor: AppColors.shimmerBase,
            highlightColor: AppColors.shimmerHighlight,
            child: Container(
              width: radius * 2,
              height: radius * 2,
              color: AppColors.shimmerBase,
            ),
          ),
          errorWidget: (context, url, error) => Container(
            width: radius * 2,
            height: radius * 2,
            color: AppColors.primary.withValues(alpha: 0.15),
            alignment: Alignment.center,
            child: Text(
              _initials,
              style: AppTextStyles.bodyBold.copyWith(
                color: AppColors.primary,
                fontSize: radius * 0.7,
              ),
            ),
          ),
        ),
      ),
    );

    final wrappedAvatar = borderWidth > 0
        ? Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: borderColor ?? AppColors.primary,
                width: borderWidth,
              ),
            ),
            child: avatar,
          )
        : avatar;

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: wrappedAvatar,
      );
    }

    return wrappedAvatar;
  }
}
