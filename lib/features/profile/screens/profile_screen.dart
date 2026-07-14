import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/profile_avatar.dart';
import '../../../core/routes/app_routes.dart';
import '../../../data/hardcoded/mock_data.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockData.users[0]; // Admin profile

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const CustomAppBar(title: 'Profile'),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildProfileHeader(user.profileImage, user.name, user.role, user.email, user.phone),
            const SizedBox(height: 24),
            _buildSection(context, 'Account', [
              _SettingsItem(
                icon: Icons.edit_rounded,
                title: 'Edit Profile',
                color: AppColors.primary,
                onTap: () {},
              ),
              _SettingsItem(
                icon: Icons.lock_rounded,
                title: 'Change Password',
                color: AppColors.secondary,
                onTap: () {},
              ),
              _SettingsItem(
                icon: Icons.notifications_rounded,
                title: 'Notification Settings',
                color: AppColors.accent,
                onTap: () {},
              ),
            ]),
            _buildSection(context, 'App', [
              _SettingsItem(
                icon: Icons.language_rounded,
                title: 'Language',
                color: AppColors.info,
                trailing: Text('English', style: AppTextStyles.caption),
                onTap: () {},
              ),
              _SettingsItem(
                icon: Icons.dark_mode_rounded,
                title: 'Theme',
                color: const Color(0xFF6A1B9A),
                trailing: Switch(
                  value: false,
                  onChanged: (val) {},
                  activeThumbColor: AppColors.primary,
                ),
                onTap: () {},
              ),
              _SettingsItem(
                icon: Icons.info_outline_rounded,
                title: 'About',
                color: AppColors.textSecondary,
                onTap: () {},
              ),
            ]),
            _buildSection(context, 'Support', [
              _SettingsItem(
                icon: Icons.help_outline_rounded,
                title: 'Help Center',
                color: AppColors.success,
                onTap: () {},
              ),
              _SettingsItem(
                icon: Icons.bug_report_rounded,
                title: 'Report Issue',
                color: AppColors.warning,
                onTap: () {},
              ),
              _SettingsItem(
                icon: Icons.privacy_tip_rounded,
                title: 'Privacy Policy',
                color: AppColors.info,
                onTap: () {},
              ),
            ]),
            const SizedBox(height: 16),
            _buildLogoutButton(context),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(
      String imageUrl, String name, String role, String email, String phone) {
    String roleDisplay;
    switch (role) {
      case 'admin':
        roleDisplay = 'Administrator';
        break;
      case 'teacher':
        roleDisplay = 'Teacher';
        break;
      case 'student':
        roleDisplay = 'Student';
        break;
      case 'parent':
        roleDisplay = 'Parent';
        break;
      default:
        roleDisplay = role;
    }

    return Column(
      children: [
        ProfileAvatar(
          imageUrl: imageUrl,
          name: name,
          radius: 48,
          borderColor: AppColors.primary,
          borderWidth: 3,
        ),
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(name, style: AppTextStyles.heading2, maxLines: 1, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            roleDisplay,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.email_rounded, size: 14, color: AppColors.textHint),
            const SizedBox(width: 6),
            Flexible(child: Text(email, style: AppTextStyles.caption, maxLines: 1, overflow: TextOverflow.ellipsis)),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.phone_rounded, size: 14, color: AppColors.textHint),
            const SizedBox(width: 6),
            Text(phone, style: AppTextStyles.caption),
          ],
        ),
      ],
    );
  }

  Widget _buildSection(BuildContext context, String title, List<_SettingsItem> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.label.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
              fontSize: 12,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: AppColors.cardColor,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: List.generate(items.length, (index) {
                final item = items[index];
                return Column(
                  children: [
                    ListTile(
                      onTap: item.onTap,
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: item.color.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(item.icon, color: item.color, size: 20),
                      ),
                      title: Text(item.title, style: AppTextStyles.body),
                      trailing: item.trailing ??
                          const Icon(Icons.chevron_right_rounded,
                              color: AppColors.textHint, size: 22),
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                    ),
                    if (index < items.length - 1)
                      Divider(
                        height: 1,
                        indent: 60,
                        color: AppColors.border.withValues(alpha: 0.5),
                      ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: () {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text('Logout'),
                content: const Text('Are you sure you want to logout?'),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(ctx);
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        AppRoutes.login,
                        (route) => false,
                      );
                    },
                    child: Text('Logout',
                        style: GoogleFonts.poppins(
                            color: AppColors.error, fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            );
          },
          icon: const Icon(Icons.logout_rounded, size: 20),
          label: Text('Logout', style: AppTextStyles.button.copyWith(color: Colors.white)),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.error,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
    );
  }
}

class _SettingsItem {
  final IconData icon;
  final String title;
  final Color color;
  final Widget? trailing;
  final VoidCallback onTap;

  const _SettingsItem({
    required this.icon,
    required this.title,
    required this.color,
    this.trailing,
    required this.onTap,
  });
}
