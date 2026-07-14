import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/profile_avatar.dart';
import '../../../core/widgets/stat_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/custom_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../core/routes/app_routes.dart';
import '../../../data/hardcoded/mock_data.dart';

class StudentDashboardScreen extends StatefulWidget {
  const StudentDashboardScreen({super.key});

  @override
  State<StudentDashboardScreen> createState() => _StudentDashboardScreenState();
}

class _StudentDashboardScreenState extends State<StudentDashboardScreen> {
  int _currentIndex = 0;

  // Student: Aarav Patel (STU001) — Class 9-A
  final _student = MockData.students[0];

  String get _todayDayName => DateFormat('EEEE').format(DateTime.now());

  List<dynamic> get _todayPeriods {
    final timetables = MockData.getTimetableByClass(_student.className, _student.section);
    for (final tt in timetables) {
      if (tt.day == _todayDayName) {
        return tt.periods;
      }
    }
    return [];
  }

  Color _subjectColor(String subject) {
    switch (subject) {
      case 'Mathematics':
        return AppColors.primary;
      case 'English':
        return AppColors.secondary;
      case 'Science':
      case 'Physics':
      case 'Chemistry':
      case 'Biology':
        return AppColors.info;
      case 'Hindi':
        return AppColors.accent;
      case 'Social Studies':
      case 'History':
      case 'Geography':
        return AppColors.warning;
      case 'Physical Education':
        return AppColors.success;
      case 'Computer Science':
      case 'Computer Applications':
        return const Color(0xFF9C27B0);
      default:
        return AppColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: Text(_student.name, style: AppTextStyles.heading3),
        backgroundColor: AppColors.surface,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Badge(
              smallSize: 8,
              child: const Icon(Icons.notifications_outlined, color: AppColors.textPrimary),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ProfileAvatar(
              imageUrl: _student.profileImage,
              name: _student.name,
              radius: 18,
              onTap: () => Navigator.pushNamed(context, AppRoutes.profile),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            _buildStudentInfoCard(),
            const SizedBox(height: 20),
            _buildTodayTimetable(),
            const SizedBox(height: 20),
            _buildStatsRow(),
            const SizedBox(height: 20),
            _buildMyAttendance(),
            const SizedBox(height: 20),
            _buildFeeSummary(),
            const SizedBox(height: 20),
            _buildUpcomingExams(),
            const SizedBox(height: 20),
            _buildAnnouncements(),
            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
          if (index == 1) {
            Navigator.pushNamed(context, AppRoutes.timetableView);
          } else if (index == 2) {
            Navigator.pushNamed(context, AppRoutes.examList);
          } else if (index == 3) {
            Navigator.pushNamed(context, AppRoutes.profile);
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textHint,
        selectedLabelStyle: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600),
        unselectedLabelStyle: GoogleFonts.poppins(fontSize: 12),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today_rounded), label: 'Timetable'),
          BottomNavigationBarItem(icon: Icon(Icons.school_rounded), label: 'Results'),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildStudentInfoCard() {
    return CustomCard(
      gradient: AppColors.primaryGradient,
      child: Row(
        children: [
          ProfileAvatar(
            imageUrl: _student.profileImage,
            name: _student.name,
            radius: 32,
            borderColor: Colors.white,
            borderWidth: 2,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _student.name,
                  style: AppTextStyles.heading3.copyWith(color: Colors.white, fontSize: 18),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  '${_student.fullClassName} | Roll No: ${_student.rollNo}',
                  style: GoogleFonts.poppins(fontSize: 13, color: Colors.white70),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  'Enrollment: ${_student.enrollmentNo}',
                  style: GoogleFonts.poppins(fontSize: 12, color: Colors.white60),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTodayTimetable() {
    final periods = _todayPeriods;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: "Today's Timetable",
          actionText: 'Full Week',
          onActionTap: () => Navigator.pushNamed(context, AppRoutes.timetableView),
        ),
        if (periods.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: CustomCard(
              margin: EdgeInsets.zero,
              child: Row(
                children: [
                  const Icon(Icons.weekend_rounded, color: AppColors.success),
                  const SizedBox(width: 12),
                  Text('No classes scheduled for today!',
                      style: AppTextStyles.body.copyWith(color: AppColors.success)),
                ],
              ),
            ),
          )
        else
          ...List.generate(periods.length, (index) {
            final period = periods[index];
            final color = _subjectColor(period.subject);
            final showBreak = index == 3; // After period 3 (10:15 AM) — break
            final showLunch = index == 5; // After period 5 (12:00 PM) — lunch

            return Column(
              children: [
                if (showBreak)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                    child: Row(
                      children: [
                        const Expanded(child: Divider()),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text('Break (10:15 - 10:30 AM)',
                              style: AppTextStyles.overline.copyWith(color: AppColors.warning)),
                        ),
                        const Expanded(child: Divider()),
                      ],
                    ),
                  ),
                if (showLunch)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                    child: Row(
                      children: [
                        const Expanded(child: Divider()),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text('Lunch (12:00 - 12:45 PM)',
                              style: AppTextStyles.overline.copyWith(color: AppColors.accent)),
                        ),
                        const Expanded(child: Divider()),
                      ],
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.cardColor,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.04),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: IntrinsicHeight(
                      child: Row(
                        children: [
                          Container(
                            width: 4,
                            decoration: BoxDecoration(
                              color: color,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(10),
                                bottomLeft: Radius.circular(10),
                              ),
                            ),
                          ),
                          Container(
                            width: 40,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Center(
                              child: Text(
                                'P${period.periodNo}',
                                style: AppTextStyles.bodyBold.copyWith(color: color),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(period.subject, style: AppTextStyles.bodyBold, maxLines: 1, overflow: TextOverflow.ellipsis),
                                  const SizedBox(height: 2),
                                  Text(period.teacher, style: AppTextStyles.caption, maxLines: 1, overflow: TextOverflow.ellipsis),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '${period.startTime} - ${period.endTime}',
                                  style: AppTextStyles.overline,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Room ${period.roomNo}',
                                  style: AppTextStyles.overline.copyWith(color: color),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          }),
      ],
    );
  }

  Widget _buildStatsRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: StatCard(
              icon: Icons.check_circle_rounded,
              title: 'Attendance',
              value: '${_student.attendancePercentage}%',
              color: AppColors.success,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: StatCard(
              icon: Icons.currency_rupee_rounded,
              title: 'Fees Paid',
              value: _formatCurrency(_student.paidFees),
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: StatCard(
              icon: Icons.pending_rounded,
              title: 'Pending',
              value: _formatCurrency(_student.pendingFees),
              color: _student.pendingFees > 0 ? AppColors.error : AppColors.success,
            ),
          ),
        ],
      ),
    );
  }

  String _formatCurrency(double amount) {
    if (amount >= 100000) {
      return '${(amount / 100000).toStringAsFixed(1)}L';
    } else if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(1)}K';
    }
    return amount.toInt().toString();
  }

  Widget _buildMyAttendance() {
    final attendance = MockData.getAttendanceByStudent(_student.id);
    final last7 = attendance.length > 7 ? attendance.sublist(attendance.length - 7) : attendance;
    final present = last7.where((a) => a.isPresent).length;
    final percentage = last7.isEmpty ? 0.0 : (present / last7.length) * 100;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'My Attendance',
          actionText: 'View Report',
          onActionTap: () => Navigator.pushNamed(context, AppRoutes.attendanceReport),
        ),
        CustomCard(
          child: Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: last7.map((a) {
                    Color color;
                    String label;
                    if (a.isPresent) {
                      color = AppColors.present;
                      label = 'P';
                    } else if (a.isAbsent) {
                      color = AppColors.absent;
                      label = 'A';
                    } else if (a.isLate) {
                      color = AppColors.late;
                      label = 'L';
                    } else {
                      color = AppColors.halfDay;
                      label = 'H';
                    }
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Column(
                        children: [
                          Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.15),
                              shape: BoxShape.circle,
                              border: Border.all(color: color, width: 2),
                            ),
                            child: Center(
                              child: Text(
                                label,
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: color,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            DateFormat('E').format(a.date).substring(0, 2),
                            style: AppTextStyles.overline,
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Last 7 days: ', style: AppTextStyles.caption),
                  Text(
                    '${percentage.toStringAsFixed(0)}%',
                    style: AppTextStyles.bodyBold.copyWith(
                      color: percentage >= 75 ? AppColors.success : AppColors.error,
                    ),
                  ),
                  Text(' attendance', style: AppTextStyles.caption),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFeeSummary() {
    final paid = _student.paidFees;
    final total = _student.totalFees;
    final pending = _student.pendingFees;
    final percent = total > 0 ? paid / total : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Fee Summary'),
        CustomCard(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Paid', style: AppTextStyles.caption),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            NumberFormat.currency(locale: 'en_IN', symbol: '\u20B9', decimalDigits: 0).format(paid),
                            style: AppTextStyles.bodyBold.copyWith(color: AppColors.success),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('Pending', style: AppTextStyles.caption),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            NumberFormat.currency(locale: 'en_IN', symbol: '\u20B9', decimalDigits: 0).format(pending),
                            style: AppTextStyles.bodyBold.copyWith(
                              color: pending > 0 ? AppColors.error : AppColors.success,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              LinearPercentIndicator(
                lineHeight: 10,
                percent: percent.clamp(0.0, 1.0),
                backgroundColor: AppColors.border,
                progressColor: AppColors.success,
                barRadius: const Radius.circular(5),
                padding: EdgeInsets.zero,
              ),
              const SizedBox(height: 8),
              Text(
                'Total: ${NumberFormat.currency(locale: 'en_IN', symbol: '\u20B9', decimalDigits: 0).format(total)}',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildUpcomingExams() {
    final exams = MockData.exams.where((e) => e.date.isAfter(DateTime.now())).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Upcoming Exams',
          actionText: 'View All',
          onActionTap: () => Navigator.pushNamed(context, AppRoutes.examList),
        ),
        if (exams.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: CustomCard(
              margin: EdgeInsets.zero,
              child: Row(
                children: [
                  const Icon(Icons.info_outline_rounded, color: AppColors.textHint),
                  const SizedBox(width: 12),
                  Text('No upcoming exams.', style: AppTextStyles.caption),
                ],
              ),
            ),
          )
        else
          ...exams.map((exam) {
            return CustomCard(
              onTap: () => Navigator.pushNamed(context, AppRoutes.examDetail, arguments: exam),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.warningLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Text(
                          DateFormat('dd').format(exam.date),
                          style: AppTextStyles.bodyBold.copyWith(color: AppColors.warning),
                        ),
                        Text(
                          DateFormat('MMM').format(exam.date),
                          style: AppTextStyles.overline.copyWith(color: AppColors.warning),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(exam.examName, style: AppTextStyles.bodyBold),
                        const SizedBox(height: 2),
                        Text('${exam.subject} | ${exam.totalMarks.toInt()} marks',
                            style: AppTextStyles.caption),
                      ],
                    ),
                  ),
                  StatusBadge(label: exam.examType, color: AppColors.info),
                ],
              ),
            );
          }),
      ],
    );
  }

  Widget _buildAnnouncements() {
    final announcements = MockData.announcements.take(2).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Announcements',
          actionText: 'View All',
          onActionTap: () => Navigator.pushNamed(context, AppRoutes.announcementList),
        ),
        ...announcements.map((a) {
          return CustomCard(
            onTap: () {},
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 4,
                  height: 50,
                  decoration: BoxDecoration(
                    color: a.isUrgent
                        ? AppColors.error
                        : a.isImportant
                            ? AppColors.warning
                            : AppColors.info,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(a.title, style: AppTextStyles.bodyBold, maxLines: 1, overflow: TextOverflow.ellipsis),
                          ),
                          StatusBadge.priority(a.priority),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(a.message, style: AppTextStyles.caption, maxLines: 2, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
