import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../../data/hardcoded/mock_data.dart';
import '../../../data/models/timetable_model.dart';

class TimetableScreen extends StatefulWidget {
  const TimetableScreen({super.key});

  @override
  State<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedClass = 'Class 10-A';

  final List<String> _classOptions = [
    'Class 10-A',
    'Class 11-Science',
  ];

  final List<String> _days = AppConstants.weekDays;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _days.length, vsync: this);

    // Set initial tab to today's day
    final today = DateTime.now().weekday; // 1=Mon, 6=Sat, 7=Sun
    if (today >= 1 && today <= 6) {
      _tabController.index = today - 1;
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  String get _className {
    final parts = _selectedClass.split('-');
    return parts[0].trim();
  }

  String get _section {
    final parts = _selectedClass.split('-');
    return parts.length > 1 ? parts[1].trim() : '';
  }

  List<TimetableModel> get _timetables {
    return MockData.getTimetableByClass(_className, _section);
  }

  Color _subjectColor(String subject) {
    switch (subject) {
      case 'Mathematics':
        return AppColors.primary;
      case 'English':
        return AppColors.secondary;
      case 'Science':
      case 'Physics':
        return const Color(0xFF1565C0);
      case 'Chemistry':
        return const Color(0xFF6A1B9A);
      case 'Biology':
        return const Color(0xFF2E7D32);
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
        return const Color(0xFF00838F);
      case 'Accountancy':
        return const Color(0xFF4E342E);
      case 'Business Studies':
        return const Color(0xFF37474F);
      case 'Economics':
        return const Color(0xFF1B5E20);
      default:
        return AppColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: CustomAppBar(
        title: 'Timetable',
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primary,
          indicatorWeight: 3,
          labelStyle: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600),
          unselectedLabelStyle: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w400),
          tabAlignment: TabAlignment.start,
          tabs: _days.map((d) => Tab(text: d.substring(0, 3))).toList(),
        ),
      ),
      body: Column(
        children: [
          _buildClassSelector(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: _days.map((day) => _buildDaySchedule(day)).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClassSelector() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: _selectedClass,
            isExpanded: true,
            icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.primary),
            style: AppTextStyles.body,
            items: _classOptions.map((c) {
              return DropdownMenuItem(value: c, child: Text(c));
            }).toList(),
            onChanged: (val) {
              if (val != null) setState(() => _selectedClass = val);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDaySchedule(String day) {
    final timetable = _timetables.where((t) => t.day == day).toList();

    if (timetable.isEmpty) {
      return const EmptyStateWidget(
        icon: Icons.weekend_rounded,
        title: 'No Classes',
        message: 'No timetable available for this day.',
      );
    }

    final periods = timetable.first.periods;

    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      itemCount: periods.length,
      itemBuilder: (context, index) {
        final period = periods[index];
        final color = _subjectColor(period.subject);

        // Determine if there's a break or lunch before this period
        Widget? breakWidget;
        if (period.periodNo == 4) {
          breakWidget = _buildBreakSlot('Break', '10:15 - 10:30 AM', Icons.coffee_rounded, AppColors.warning);
        } else if (period.periodNo == 6) {
          breakWidget = _buildBreakSlot('Lunch Break', '12:00 - 12:45 PM', Icons.restaurant_rounded, AppColors.accent);
        }

        return Column(
          children: [
            if (breakWidget case final widget?) widget,
            Container(
              margin: const EdgeInsets.only(bottom: 8),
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
              child: IntrinsicHeight(
                child: Row(
                  children: [
                    Container(
                      width: 5,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          bottomLeft: Radius.circular(12),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: color.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Text(
                                  'P${period.periodNo}',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: color,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    period.subject,
                                    style: AppTextStyles.bodyBold.copyWith(fontSize: 15),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Icon(Icons.person_rounded, size: 14, color: AppColors.textHint),
                                      const SizedBox(width: 4),
                                      Expanded(
                                        child: Text(
                                          period.teacher,
                                          style: AppTextStyles.caption,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.access_time_rounded, size: 13, color: AppColors.textHint),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${period.startTime}\n${period.endTime}',
                                      style: AppTextStyles.overline.copyWith(height: 1.4),
                                      textAlign: TextAlign.end,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: color.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    period.roomNo,
                                    style: GoogleFonts.poppins(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      color: color,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildBreakSlot(String label, String time, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.15)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 8),
          Text(
            '$label  |  $time',
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
