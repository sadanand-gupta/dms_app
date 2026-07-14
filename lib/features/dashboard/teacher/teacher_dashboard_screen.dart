import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/profile_avatar.dart';
import '../../../core/widgets/stat_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/custom_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../core/routes/app_routes.dart';
import '../../../data/hardcoded/mock_data.dart';
import '../../../data/models/timetable_model.dart';

class TeacherDashboardScreen extends StatefulWidget {
  const TeacherDashboardScreen({super.key});

  @override
  State<TeacherDashboardScreen> createState() => _TeacherDashboardScreenState();
}

class _TeacherDashboardScreenState extends State<TeacherDashboardScreen> {
  int _currentIndex = 0;

  // Teacher: Sunita Sharma (TCH002)
  final _teacher = MockData.teachers[1];

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  String get _todayDayName {
    return DateFormat('EEEE').format(DateTime.now());
  }

  List<PeriodModel> get _todayPeriods {
    final dayName = _todayDayName;
    final allTimetables = MockData.timetables;
    final List<PeriodModel> periods = [];
    for (final tt in allTimetables) {
      if (tt.day == dayName) {
        for (final period in tt.periods) {
          if (period.teacher == _teacher.name) {
            periods.add(PeriodModel(
              periodNo: period.periodNo,
              subject: period.subject,
              teacher: '${tt.className}-${tt.section}',
              startTime: period.startTime,
              endTime: period.endTime,
              roomNo: period.roomNo,
            ));
          }
        }
      }
    }
    periods.sort((a, b) => a.periodNo.compareTo(b.periodNo));
    return periods;
  }

  int get _totalStudentsCount {
    int count = 0;
    for (final cls in MockData.classes) {
      final fullName = '${cls.className}-${cls.section}';
      if (_teacher.classes.contains(fullName)) {
        count += cls.totalStudents;
      }
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        title: Text('Dashboard', style: AppTextStyles.heading3),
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
              imageUrl: _teacher.profileImage,
              name: _teacher.name,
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
            _buildGreetingSection(),
            const SizedBox(height: 16),
            _buildMyClassesToday(),
            const SizedBox(height: 20),
            _buildStatsRow(),
            const SizedBox(height: 20),
            _buildQuickActions(),
            const SizedBox(height: 20),
            _buildRecentAnnouncements(),
            const SizedBox(height: 20),
            _buildUpcomingExams(),
            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
          if (index == 3) {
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
          BottomNavigationBarItem(icon: Icon(Icons.class_rounded), label: 'My Classes'),
          BottomNavigationBarItem(icon: Icon(Icons.fact_check_rounded), label: 'Attendance'),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildGreetingSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$_greeting,',
            style: AppTextStyles.subtitle,
          ),
          Text(
            _teacher.name,
            style: AppTextStyles.heading2,
          ),
          const SizedBox(height: 4),
          Text(
            DateFormat('EEEE, d MMMM yyyy').format(DateTime.now()),
            style: AppTextStyles.caption,
          ),
        ],
      ),
    );
  }

  Widget _buildMyClassesToday() {
    final periods = _todayPeriods;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'My Classes Today',
          actionText: 'Timetable',
          onActionTap: () => Navigator.pushNamed(context, AppRoutes.timetableView),
        ),
        if (periods.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: CustomCard(
              margin: EdgeInsets.zero,
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.successLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.celebration_rounded, color: AppColors.success),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'No classes scheduled for today!',
                      style: AppTextStyles.body.copyWith(color: AppColors.success),
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          SizedBox(
            height: 130,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: periods.length,
              itemBuilder: (context, index) {
                final period = periods[index];
                final colors = [
                  AppColors.primary,
                  AppColors.secondary,
                  AppColors.accent,
                  AppColors.info,
                  AppColors.error,
                ];
                final color = colors[index % colors.length];
                return Container(
                  width: 200,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: color.withValues(alpha: 0.2)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: color,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              'Period ${period.periodNo}',
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            'Room ${period.roomNo}',
                            style: AppTextStyles.caption.copyWith(fontSize: 10),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        period.subject,
                        style: AppTextStyles.bodyBold.copyWith(color: color),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        period.teacher,
                        style: AppTextStyles.caption,
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Icon(Icons.access_time_rounded, size: 13, color: AppColors.textHint),
                          const SizedBox(width: 4),
                          Text(
                            '${period.startTime} - ${period.endTime}',
                            style: AppTextStyles.overline,
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _buildStatsRow() {
    final periods = _todayPeriods;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: StatCard(
              icon: Icons.class_rounded,
              title: 'Total Classes',
              value: '${_teacher.classes.length}',
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: StatCard(
              icon: Icons.people_rounded,
              title: 'Total Students',
              value: '$_totalStudentsCount',
              color: AppColors.secondary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: StatCard(
              icon: Icons.check_circle_rounded,
              title: "Today's Classes",
              value: '${periods.length}',
              color: AppColors.accent,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      {'icon': Icons.fact_check_rounded, 'label': 'Mark\nAttendance', 'color': AppColors.primary, 'route': AppRoutes.markAttendance},
      {'icon': Icons.edit_note_rounded, 'label': 'Enter\nMarks', 'color': AppColors.secondary, 'route': AppRoutes.enterMarks},
      {'icon': Icons.assignment_rounded, 'label': 'Assign-\nments', 'color': AppColors.accent, 'route': ''},
      {'icon': Icons.event_busy_rounded, 'label': 'Leave\nRequest', 'color': AppColors.info, 'route': ''},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Quick Actions'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: actions.map((action) {
              final color = action['color'] as Color;
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    final route = action['route'] as String;
                    if (route.isNotEmpty) {
                      Navigator.pushNamed(context, route);
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: color.withValues(alpha: 0.15)),
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.15),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(action['icon'] as IconData, color: color, size: 22),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          action['label'] as String,
                          style: AppTextStyles.caption.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                            fontSize: 11,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildRecentAnnouncements() {
    final announcements = MockData.announcements.take(3).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Recent Announcements',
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
                            child: Text(
                              a.title,
                              style: AppTextStyles.bodyBold,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          StatusBadge.priority(a.priority),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        a.message,
                        style: AppTextStyles.caption,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        DateFormat('d MMM yyyy').format(a.date),
                        style: AppTextStyles.overline,
                      ),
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

  Widget _buildUpcomingExams() {
    final teacherSubjects = _teacher.subjects.toSet();
    final upcomingExams = MockData.exams
        .where((e) =>
            e.date.isAfter(DateTime.now()) &&
            teacherSubjects.contains(e.subject))
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Upcoming Exams',
          actionText: 'View All',
          onActionTap: () => Navigator.pushNamed(context, AppRoutes.examList),
        ),
        if (upcomingExams.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: CustomCard(
              margin: EdgeInsets.zero,
              child: Row(
                children: [
                  Icon(Icons.info_outline_rounded, color: AppColors.textHint),
                  const SizedBox(width: 12),
                  Text('No upcoming exams for your subjects.', style: AppTextStyles.caption),
                ],
              ),
            ),
          )
        else
          ...upcomingExams.map((exam) {
            return CustomCard(
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.examDetail,
                arguments: exam,
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Text(
                          DateFormat('dd').format(exam.date),
                          style: AppTextStyles.bodyBold.copyWith(color: AppColors.primary),
                        ),
                        Text(
                          DateFormat('MMM').format(exam.date),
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
                          '${exam.className} | ${exam.subject} | ${exam.totalMarks.toInt()} marks',
                          style: AppTextStyles.caption,
                        ),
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
}
