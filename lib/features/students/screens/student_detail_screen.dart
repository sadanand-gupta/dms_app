import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/custom_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../core/widgets/profile_avatar.dart';
import '../../../data/hardcoded/mock_data.dart';
import '../../../data/models/student_model.dart';
import '../../../data/models/attendance_model.dart';

class StudentDetailScreen extends StatelessWidget {
  final StudentModel student;

  const StudentDetailScreen({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildProfileCard(),
                const SizedBox(height: 8),
                _buildPersonalInfoCard(),
                const SizedBox(height: 8),
                _buildParentDetailsCard(),
                const SizedBox(height: 8),
                _buildAcademicOverviewCard(),
                const SizedBox(height: 8),
                _buildFeeSummaryCard(),
                const SizedBox(height: 8),
                _buildRecentAttendance(),
                const SizedBox(height: 8),
                _buildActionButtons(context),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────── SLIVER APP BAR ─────────────────────────

  Widget _buildSliverAppBar(BuildContext context) {
    final appBarHeight = (MediaQuery.of(context).size.height * 0.3).clamp(180.0, 240.0);
    return SliverAppBar(
      expandedHeight: appBarHeight,
      pinned: true,
      backgroundColor: AppColors.primary,
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.25),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 20),
        ),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.25),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.edit_rounded, color: Colors.white, size: 20),
          ),
          onPressed: () {},
        ),
        const SizedBox(width: 4),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            // Background gradient
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary,
                    AppColors.primaryLight,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            // Decorative circles
            Positioned(
              right: -30,
              top: -30,
              child: Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.06),
                ),
              ),
            ),
            Positioned(
              left: -20,
              bottom: -20,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.05),
                ),
              ),
            ),
            // Student info at bottom
            Positioned(
              left: 20,
              right: 20,
              bottom: 20,
              child: Row(
                children: [
                  ProfileAvatar(
                    imageUrl: student.profileImage,
                    name: student.name,
                    radius: 34,
                    borderColor: Colors.white,
                    borderWidth: 3,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          student.name,
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${student.fullClassName} | Roll No: ${student.rollNo}',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: Colors.white.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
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

  // ───────────────────────── PROFILE CARD ─────────────────────────

  Widget _buildProfileCard() {
    return CustomCard(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Enrollment No',
                  style: AppTextStyles.caption,
                ),
                const SizedBox(height: 2),
                Text(
                  student.enrollmentNo,
                  style: AppTextStyles.bodyBold,
                ),
              ],
            ),
          ),
          StatusBadge(
            label: student.status,
            color: student.status == 'Active'
                ? AppColors.success
                : AppColors.error,
          ),
        ],
      ),
    );
  }

  // ───────────────────────── PERSONAL INFO ─────────────────────────

  Widget _buildPersonalInfoCard() {
    return CustomCard(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Personal Information',
            style: AppTextStyles.heading3.copyWith(fontSize: 16),
          ),
          const SizedBox(height: 12),
          _infoRow(
            Icons.cake_outlined,
            'Date of Birth',
            '${DateFormat('dd MMM yyyy').format(student.dateOfBirth)} (${student.age} yrs)',
          ),
          _infoRow(
            Icons.person_outline,
            'Gender',
            student.gender,
          ),
          _infoRow(
            Icons.bloodtype_outlined,
            'Blood Group',
            student.bloodGroup,
          ),
          _infoRow(
            Icons.category_outlined,
            'Category',
            student.category,
          ),
          _infoRow(
            Icons.location_on_outlined,
            'Address',
            student.address,
            isLast: true,
          ),
        ],
      ),
    );
  }

  // ───────────────────────── PARENT DETAILS ─────────────────────────

  Widget _buildParentDetailsCard() {
    return CustomCard(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Parent/Guardian Details',
            style: AppTextStyles.heading3.copyWith(fontSize: 16),
          ),
          const SizedBox(height: 12),
          _contactRow(
            "Father's Name",
            student.fatherName,
            student.fatherPhone,
          ),
          const Divider(height: 16, color: AppColors.divider),
          _contactRow(
            "Mother's Name",
            student.motherName,
            student.motherPhone,
          ),
          if (student.guardianName.isNotEmpty) ...[
            const Divider(height: 16, color: AppColors.divider),
            _contactRow(
              'Guardian',
              student.guardianName,
              student.guardianPhone,
            ),
          ],
        ],
      ),
    );
  }

  Widget _contactRow(String role, String name, String phone) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(role, style: AppTextStyles.caption),
        const SizedBox(height: 4),
        Text(name, style: AppTextStyles.bodyBold),
        const SizedBox(height: 2),
        Row(
          children: [
            Icon(Icons.phone_outlined, size: 14, color: AppColors.textSecondary),
            const SizedBox(width: 4),
            Text(phone, style: AppTextStyles.caption),
          ],
        ),
      ],
    );
  }

  // ───────────────────────── ACADEMIC OVERVIEW ─────────────────────────

  Widget _buildAcademicOverviewCard() {
    return CustomCard(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Academic Overview',
            style: AppTextStyles.heading3.copyWith(fontSize: 16),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              // Attendance circular indicator
              CircularPercentIndicator(
                radius: 48,
                lineWidth: 8,
                percent: (student.attendancePercentage / 100).clamp(0.0, 1.0),
                center: Text(
                  '${student.attendancePercentage.toStringAsFixed(1)}%',
                  style: AppTextStyles.bodyBold.copyWith(
                    fontSize: 13,
                    color: _attendanceColor(student.attendancePercentage),
                  ),
                ),
                progressColor: _attendanceColor(student.attendancePercentage),
                backgroundColor:
                    _attendanceColor(student.attendancePercentage)
                        .withValues(alpha: 0.15),
                circularStrokeCap: CircularStrokeCap.round,
                animation: true,
                animationDuration: 800,
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _statRow('Attendance', '${student.attendancePercentage}%'),
                    const SizedBox(height: 8),
                    _statRow('Class', student.fullClassName),
                    const SizedBox(height: 8),
                    _statRow('Admission', DateFormat('dd MMM yyyy').format(student.admissionDate)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _attendanceColor(double percentage) {
    if (percentage >= 90) return AppColors.success;
    if (percentage >= 75) return AppColors.warning;
    return AppColors.error;
  }

  Widget _statRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.caption),
        Text(value, style: AppTextStyles.bodyBold.copyWith(fontSize: 13)),
      ],
    );
  }

  // ───────────────────────── FEE SUMMARY ─────────────────────────

  Widget _buildFeeSummaryCard() {
    final feePercentage = student.feeCompletionPercentage;

    return CustomCard(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Fee Summary',
                style: AppTextStyles.heading3.copyWith(fontSize: 16),
              ),
              StatusBadge.fee(
                student.pendingFees > 0 ? 'Pending' : 'Paid',
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Fee amounts
          Row(
            children: [
              Expanded(
                child: _feeAmountColumn(
                  'Total Fees',
                  student.totalFees,
                  AppColors.textPrimary,
                ),
              ),
              Expanded(
                child: _feeAmountColumn(
                  'Paid',
                  student.paidFees,
                  AppColors.success,
                ),
              ),
              Expanded(
                child: _feeAmountColumn(
                  'Pending',
                  student.pendingFees,
                  student.pendingFees > 0
                      ? AppColors.error
                      : AppColors.success,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: (feePercentage / 100).clamp(0.0, 1.0),
              backgroundColor: AppColors.error.withValues(alpha: 0.12),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.success),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${feePercentage.toStringAsFixed(0)}% paid',
            style: AppTextStyles.caption.copyWith(
              color: AppColors.success,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _feeAmountColumn(String label, double amount, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.caption),
        const SizedBox(height: 4),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            '\u20B9${NumberFormat('#,##,###').format(amount)}',
            style: AppTextStyles.bodyBold.copyWith(color: color),
          ),
        ),
      ],
    );
  }

  // ───────────────────────── RECENT ATTENDANCE ─────────────────────────

  Widget _buildRecentAttendance() {
    final attendanceRecords =
        MockData.getAttendanceByStudent(student.id);
    // Sort by date descending, take last 7
    attendanceRecords.sort((a, b) => a.date.compareTo(b.date));
    final last7 = attendanceRecords.length > 7
        ? attendanceRecords.sublist(attendanceRecords.length - 7)
        : attendanceRecords;

    return CustomCard(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recent Attendance',
            style: AppTextStyles.heading3.copyWith(fontSize: 16),
          ),
          const SizedBox(height: 16),
          if (last7.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'No attendance records available',
                  style: AppTextStyles.caption,
                ),
              ),
            )
          else
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: last7.map((record) {
                  return _attendanceDot(record);
                }).toList(),
              ),
            ),
          if (last7.isNotEmpty) ...[
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _attendanceLegendItem(AppColors.present, 'Present'),
                const SizedBox(width: 16),
                _attendanceLegendItem(AppColors.absent, 'Absent'),
                const SizedBox(width: 16),
                _attendanceLegendItem(AppColors.late, 'Late'),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _attendanceDot(AttendanceModel record) {
    Color color;
    switch (record.status) {
      case 'Present':
        color = AppColors.present;
        break;
      case 'Absent':
        color = AppColors.absent;
        break;
      case 'Late':
        color = AppColors.late;
        break;
      case 'Half Day':
        color = AppColors.halfDay;
        break;
      default:
        color = AppColors.textHint;
    }

    return Column(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 2),
          ),
          child: Center(
            child: Text(
              DateFormat('E').format(record.date).substring(0, 1),
              style: GoogleFonts.poppins(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          DateFormat('dd').format(record.date),
          style: AppTextStyles.overline.copyWith(fontSize: 9),
        ),
      ],
    );
  }

  Widget _attendanceLegendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: AppTextStyles.overline,
        ),
      ],
    );
  }

  // ───────────────────────── ACTION BUTTONS ─────────────────────────

  Widget _buildActionButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: _actionButton(
              context,
              Icons.phone_rounded,
              'Call',
              AppColors.success,
              () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Calling ${student.phone}...'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _actionButton(
              context,
              Icons.email_rounded,
              'Email',
              AppColors.primary,
              () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Emailing ${student.email}...'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _actionButton(
              context,
              Icons.edit_rounded,
              'Edit',
              AppColors.accent,
              () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Edit student coming soon'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton(
    BuildContext context,
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 6),
            Text(
              label,
              style: AppTextStyles.caption.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────── HELPER: INFO ROW ─────────────────────────

  Widget _infoRow(
    IconData icon,
    String label,
    String value, {
    bool isLast = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.textSecondary),
          const SizedBox(width: 10),
          SizedBox(
            width: 100,
            child: Text(label, style: AppTextStyles.caption),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.body,
            ),
          ),
        ],
      ),
    );
  }
}
