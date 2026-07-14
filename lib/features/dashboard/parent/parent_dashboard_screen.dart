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

class ParentDashboardScreen extends StatefulWidget {
  const ParentDashboardScreen({super.key});

  @override
  State<ParentDashboardScreen> createState() => _ParentDashboardScreenState();
}

class _ParentDashboardScreenState extends State<ParentDashboardScreen> {
  int _currentIndex = 0;

  // Parent: Ramesh Patel (USR004), Child: Aarav Patel (STU001)
  final _parent = MockData.users[3];
  final _child = MockData.students[0];
  int _selectedChildIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: Text('Parent Dashboard', style: AppTextStyles.heading3),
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
              imageUrl: _parent.profileImage,
              name: _parent.name,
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
            _buildChildSelector(),
            const SizedBox(height: 12),
            _buildChildInfoCard(),
            const SizedBox(height: 16),
            _buildTodayAttendance(),
            const SizedBox(height: 16),
            _buildStatsRow(),
            const SizedBox(height: 20),
            _buildFeeStatus(),
            const SizedBox(height: 20),
            _buildRecentResults(),
            const SizedBox(height: 20),
            _buildAnnouncements(),
            const SizedBox(height: 16),
            _buildContactTeacher(),
            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
          if (index == 1) {
            Navigator.pushNamed(context, AppRoutes.attendanceReport);
          } else if (index == 2) {
            Navigator.pushNamed(context, AppRoutes.feeList);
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
          BottomNavigationBarItem(icon: Icon(Icons.fact_check_rounded), label: 'Attendance'),
          BottomNavigationBarItem(icon: Icon(Icons.currency_rupee_rounded), label: 'Fees'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_rounded), label: 'Contact'),
        ],
      ),
    );
  }

  Widget _buildChildSelector() {
    final children = ['Aarav Patel'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: List.generate(children.length, (index) {
          final selected = index == _selectedChildIndex;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(children[index]),
              selected: selected,
              onSelected: (val) {
                setState(() => _selectedChildIndex = index);
              },
              selectedColor: AppColors.primary,
              labelStyle: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : AppColors.textPrimary,
              ),
              backgroundColor: AppColors.surface,
              side: BorderSide(color: selected ? AppColors.primary : AppColors.border),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildChildInfoCard() {
    return CustomCard(
      gradient: AppColors.primaryGradient,
      child: Row(
        children: [
          ProfileAvatar(
            imageUrl: _child.profileImage,
            name: _child.name,
            radius: 36,
            borderColor: Colors.white,
            borderWidth: 2,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _child.name,
                  style: AppTextStyles.heading3.copyWith(color: Colors.white, fontSize: 20),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  '${_child.fullClassName} | Roll No: ${_child.rollNo}',
                  style: GoogleFonts.poppins(fontSize: 13, color: Colors.white70),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  'Enrollment: ${_child.enrollmentNo}',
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

  Widget _buildTodayAttendance() {
    final attendance = MockData.getAttendanceByStudent(_child.id);
    final today = attendance.where((a) {
      final now = DateTime.now();
      return a.date.year == now.year && a.date.month == now.month && a.date.day == now.day;
    }).toList();

    final status = today.isNotEmpty ? today.first.status : 'Present';
    final timeMarked = today.isNotEmpty
        ? DateFormat('hh:mm a').format(today.first.date)
        : '08:05 AM';

    return CustomCard(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: status == 'Present'
                  ? AppColors.successLight
                  : status == 'Absent'
                      ? AppColors.errorLight
                      : AppColors.warningLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              status == 'Present'
                  ? Icons.check_circle_rounded
                  : status == 'Absent'
                      ? Icons.cancel_rounded
                      : Icons.access_time_rounded,
              color: status == 'Present'
                  ? AppColors.success
                  : status == 'Absent'
                      ? AppColors.error
                      : AppColors.warning,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Today's Attendance", style: AppTextStyles.caption),
                const SizedBox(height: 4),
                StatusBadge.attendance(status),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Marked at', style: AppTextStyles.overline),
              const SizedBox(height: 2),
              Text(timeMarked, style: AppTextStyles.bodyBold.copyWith(fontSize: 13)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    // Get exam rank for child
    int rank = 0;
    for (final exam in MockData.exams) {
      for (final result in exam.results) {
        if (result.studentId == _child.id) {
          rank = result.rank;
          break;
        }
      }
      if (rank > 0) break;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: StatCard(
              icon: Icons.check_circle_rounded,
              title: 'Attendance',
              value: '${_child.attendancePercentage}%',
              color: AppColors.success,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: StatCard(
              icon: Icons.currency_rupee_rounded,
              title: 'Fee Pending',
              value: _child.pendingFees > 0
                  ? '\u20B9${NumberFormat.compact(locale: 'en_IN').format(_child.pendingFees)}'
                  : '\u20B90',
              color: _child.pendingFees > 0 ? AppColors.error : AppColors.success,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: StatCard(
              icon: Icons.emoji_events_rounded,
              title: 'Exam Rank',
              value: rank > 0 ? '#$rank' : 'N/A',
              color: AppColors.accent,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeeStatus() {
    final paid = _child.paidFees;
    final pending = _child.pendingFees;
    final total = _child.totalFees;
    final percent = total > 0 ? paid / total : 0.0;
    final formatter = NumberFormat.currency(locale: 'en_IN', symbol: '\u20B9', decimalDigits: 0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Fee Status'),
        CustomCard(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _feeInfoColumn('Paid Amount', formatter.format(paid), AppColors.success),
                  _feeInfoColumn('Pending Amount', formatter.format(pending),
                      pending > 0 ? AppColors.error : AppColors.success),
                  _feeInfoColumn('Due Date', pending > 0 ? '31 Jul 2026' : 'N/A', AppColors.warning),
                ],
              ),
              const SizedBox(height: 14),
              LinearPercentIndicator(
                lineHeight: 10,
                percent: percent.clamp(0.0, 1.0),
                backgroundColor: AppColors.border,
                progressColor: AppColors.success,
                barRadius: const Radius.circular(5),
                padding: EdgeInsets.zero,
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: pending > 0 ? () {} : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text(
                    pending > 0 ? 'Pay Now' : 'All Fees Paid',
                    style: AppTextStyles.button,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _feeInfoColumn(String label, String value, Color color) {
    return Flexible(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.overline),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(value, style: AppTextStyles.bodyBold.copyWith(color: color, fontSize: 13)),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentResults() {
    final results = <Map<String, dynamic>>[];
    for (final exam in MockData.exams) {
      for (final result in exam.results) {
        if (result.studentId == _child.id) {
          results.add({
            'exam': exam,
            'result': result,
          });
        }
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Recent Results',
          actionText: 'View All',
          onActionTap: () => Navigator.pushNamed(context, AppRoutes.examList),
        ),
        if (results.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: CustomCard(
              margin: EdgeInsets.zero,
              child: Row(
                children: [
                  const Icon(Icons.info_outline_rounded, color: AppColors.textHint),
                  const SizedBox(width: 12),
                  Text('No exam results available yet.', style: AppTextStyles.caption),
                ],
              ),
            ),
          )
        else
          ...results.map((r) {
            final exam = r['exam'] as dynamic;
            final result = r['result'] as dynamic;
            return CustomCard(
              onTap: () => Navigator.pushNamed(context, AppRoutes.examDetail, arguments: exam),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${result.marksObtained.toInt()}',
                          style: AppTextStyles.bodyBold.copyWith(
                            color: AppColors.primary,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          '/${exam.totalMarks.toInt()}',
                          style: AppTextStyles.overline.copyWith(color: AppColors.primary),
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
                        Text(
                          '${exam.subject} | ${DateFormat('d MMM yyyy').format(exam.date)}',
                          style: AppTextStyles.caption,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      StatusBadge(label: 'Grade ${result.grade}', color: AppColors.success),
                      const SizedBox(height: 4),
                      Text('Rank: #${result.rank}', style: AppTextStyles.caption),
                    ],
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }

  Widget _buildAnnouncements() {
    final announcements = MockData.announcements
        .where((a) => a.targetAudience == 'Parents' || a.targetAudience == 'All')
        .take(2)
        .toList();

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
                            child: Text(a.title, style: AppTextStyles.bodyBold,
                                maxLines: 1, overflow: TextOverflow.ellipsis),
                          ),
                          StatusBadge.priority(a.priority),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(a.message, style: AppTextStyles.caption,
                          maxLines: 2, overflow: TextOverflow.ellipsis),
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

  Widget _buildContactTeacher() {
    // Find class teacher for child's class
    final classInfo = MockData.classes.firstWhere(
      (c) => c.className == _child.className && c.section == _child.section,
      orElse: () => MockData.classes.first,
    );
    final classTeacher = MockData.getTeacherByName(classInfo.classTeacher);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton.icon(
          onPressed: () {
            if (classTeacher != null) {
              Navigator.pushNamed(context, AppRoutes.teacherDetail, arguments: classTeacher);
            }
          },
          icon: const Icon(Icons.call_rounded),
          label: Flexible(
            child: Text(
              'Contact Class Teacher - ${classInfo.classTeacher}',
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.primary,
            side: const BorderSide(color: AppColors.primary, width: 1.5),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
    );
  }
}
