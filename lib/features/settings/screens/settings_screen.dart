import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/custom_app_bar.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _smsAlerts = false;
  bool _emailAlerts = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const CustomAppBar(title: 'Settings'),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            _buildSectionLabel('General'),
            _buildSettingsCard([
              _buildListTile(
                icon: Icons.language_rounded,
                color: AppColors.primary,
                title: 'Language',
                trailing: _trailingText('English'),
                onTap: () {},
              ),
              _buildDivider(),
              _buildListTile(
                icon: Icons.calendar_today_rounded,
                color: AppColors.secondary,
                title: 'Academic Year',
                trailing: _trailingText(AppConstants.academicYear),
                onTap: () {},
              ),
              _buildDivider(),
              _buildListTile(
                icon: Icons.school_rounded,
                color: AppColors.accent,
                title: 'Institution Name',
                trailing: _trailingText(AppConstants.appNameShort),
                onTap: () {},
              ),
            ]),

            _buildSectionLabel('Notifications'),
            _buildSettingsCard([
              _buildSwitchTile(
                icon: Icons.notifications_rounded,
                color: AppColors.info,
                title: 'Push Notifications',
                value: _pushNotifications,
                onChanged: (val) => setState(() => _pushNotifications = val),
              ),
              _buildDivider(),
              _buildSwitchTile(
                icon: Icons.sms_rounded,
                color: AppColors.success,
                title: 'SMS Alerts',
                value: _smsAlerts,
                onChanged: (val) => setState(() => _smsAlerts = val),
              ),
              _buildDivider(),
              _buildSwitchTile(
                icon: Icons.email_rounded,
                color: AppColors.warning,
                title: 'Email Alerts',
                value: _emailAlerts,
                onChanged: (val) => setState(() => _emailAlerts = val),
              ),
            ]),

            _buildSectionLabel('Data'),
            _buildSettingsCard([
              _buildListTile(
                icon: Icons.backup_rounded,
                color: AppColors.primary,
                title: 'Backup Data',
                onTap: () => _showSnackBar('Backup started...'),
              ),
              _buildDivider(),
              _buildListTile(
                icon: Icons.file_download_rounded,
                color: AppColors.secondary,
                title: 'Export Data',
                onTap: () => _showSnackBar('Exporting data...'),
              ),
              _buildDivider(),
              _buildListTile(
                icon: Icons.file_upload_rounded,
                color: AppColors.accent,
                title: 'Import Data',
                onTap: () => _showSnackBar('Import feature coming soon'),
              ),
            ]),

            _buildSectionLabel('About'),
            _buildSettingsCard([
              _buildListTile(
                icon: Icons.info_outline_rounded,
                color: AppColors.textSecondary,
                title: 'App Version',
                trailing: _trailingText(AppConstants.appVersion),
                onTap: () {},
              ),
              _buildDivider(),
              _buildListTile(
                icon: Icons.system_update_rounded,
                color: AppColors.success,
                title: 'Check for Updates',
                onTap: () => _showSnackBar('You are on the latest version'),
              ),
              _buildDivider(),
              _buildListTile(
                icon: Icons.description_rounded,
                color: AppColors.info,
                title: 'Terms & Conditions',
                onTap: () {},
              ),
              _buildDivider(),
              _buildListTile(
                icon: Icons.privacy_tip_rounded,
                color: AppColors.warning,
                title: 'Privacy Policy',
                onTap: () {},
              ),
            ]),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: AppTextStyles.label.copyWith(
          fontWeight: FontWeight.w700,
          color: AppColors.textSecondary,
          fontSize: 12,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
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
        child: Column(children: children),
      ),
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required Color color,
    required String title,
    Widget? trailing,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(title, style: AppTextStyles.body),
      trailing: trailing ??
          const Icon(Icons.chevron_right_rounded, color: AppColors.textHint, size: 22),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required Color color,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      onTap: () => onChanged(!value),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(title, style: AppTextStyles.body),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeThumbColor: AppColors.primary,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      indent: 60,
      color: AppColors.border.withValues(alpha: 0.5),
    );
  }

  Widget _trailingText(String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(text, style: AppTextStyles.caption),
        const SizedBox(width: 4),
        const Icon(Icons.chevron_right_rounded, color: AppColors.textHint, size: 22),
      ],
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: GoogleFonts.poppins(fontSize: 13)),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
