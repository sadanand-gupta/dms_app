import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/profile_avatar.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../data/hardcoded/mock_data.dart';
import '../../../data/models/attendance_model.dart';
import '../../../data/models/student_model.dart';

class AttendanceListScreen extends StatefulWidget {
  const AttendanceListScreen({super.key});

  @override
  State<AttendanceListScreen> createState() => _AttendanceListScreenState();
}

class _AttendanceListScreenState extends State<AttendanceListScreen> {
  late DateTime _selectedDate;
  String _selectedClass = 'All Classes';
  late List<String> _classFilters;
  late List<AttendanceModel> _allAttendanceRecords;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
    _allAttendanceRecords = MockData.attendanceRecords;

    // Build class filter list from MockData.classes
    _classFilters = ['All Classes'];
    for (final cls in MockData.classes) {
      _classFilters.add(cls.fullClassName);
    }
  }

  void _changeDate(int days) {
    setState(() {
      _selectedDate = _selectedDate.add(Duration(days: days));
    });
  }

  String _formatDate(DateTime date) {
    return DateFormat('EEEE, d MMMM yyyy').format(date);
  }

  List<AttendanceModel> get _filteredAttendance {
    final dateOnly = DateTime(_selectedDate.year, _selectedDate.month, _selectedDate.day);

    return _allAttendanceRecords.where((record) {
      final recordDate = DateTime(record.date.year, record.date.month, record.date.day);
      final dateMatch = recordDate == dateOnly;

      if (!dateMatch) return false;

      if (_selectedClass == 'All Classes') return true;

      // Find the student and check their class
      final student = MockData.students.where((s) => s.id == record.studentId).firstOrNull;
      if (student == null) return false;

      return student.fullClassName == _selectedClass;
    }).toList();
  }

  Map<String, int> get _statusCounts {
    final filtered = _filteredAttendance;
    return {
      'Present': filtered.where((a) => a.status == 'Present').length,
      'Absent': filtered.where((a) => a.status == 'Absent').length,
      'Late': filtered.where((a) => a.status == 'Late').length,
      'Half Day': filtered.where((a) => a.status == 'Half Day').length,
    };
  }

  List<_StudentAttendanceItem> get _studentAttendanceList {
    final List<_StudentAttendanceItem> items = [];
    final filtered = _filteredAttendance;

    // Get students to display based on class filter
    List<StudentModel> studentsToShow;
    if (_selectedClass == 'All Classes') {
      // Show students who have attendance records for selected date,
      // plus all students (those without records show "Not Marked")
      final recordedIds = filtered.map((a) => a.studentId).toSet();
      studentsToShow = MockData.students.where((s) {
        if (recordedIds.contains(s.id)) return true;
        return false;
      }).toList();

      // Also add students without records from mock
      for (final student in MockData.students) {
        if (!recordedIds.contains(student.id)) {
          studentsToShow.add(student);
        }
      }
    } else {
      // Parse class name and section from filter
      final parts = _selectedClass.split('-');
      if (parts.length == 2) {
        studentsToShow = MockData.getStudentsByClass(parts[0], parts[1]);
      } else {
        studentsToShow = [];
      }
    }

    // Remove duplicates
    final seenIds = <String>{};
    final uniqueStudents = <StudentModel>[];
    for (final s in studentsToShow) {
      if (seenIds.add(s.id)) {
        uniqueStudents.add(s);
      }
    }

    for (final student in uniqueStudents) {
      final attendance = filtered.where((a) => a.studentId == student.id).firstOrNull;
      items.add(_StudentAttendanceItem(
        student: student,
        attendance: attendance,
      ));
    }

    return items;
  }

  Future<void> _onRefresh() async {
    await Future.delayed(const Duration(milliseconds: 800));
    setState(() {
      _allAttendanceRecords = MockData.attendanceRecords;
    });
  }

  @override
  Widget build(BuildContext context) {
    final counts = _statusCounts;
    final studentList = _studentAttendanceList;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const CustomAppBar(
        title: 'Attendance',
        showBackButton: true,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.markAttendance);
        },
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.edit_calendar_rounded, color: Colors.white),
        label: Text(
          'Mark Attendance',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        color: AppColors.primary,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              // Date Selector
              _buildDateSelector(),
              const SizedBox(height: 12),
              // Summary Cards
              _buildSummaryCards(counts),
              const SizedBox(height: 12),
              // Class Filter Chips
              _buildClassFilter(),
              const SizedBox(height: 8),
              // Student List
              _buildStudentList(studentList),
              const SizedBox(height: 80), // Space for FAB
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDateSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _dateArrowButton(
              icon: Icons.chevron_left_rounded,
              onTap: () => _changeDate(-1),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _selectedDate,
                    firstDate: DateTime(2025, 1, 1),
                    lastDate: DateTime.now().add(const Duration(days: 1)),
                  );
                  if (picked != null) {
                    setState(() => _selectedDate = picked);
                  }
                },
                child: Column(
                  children: [
                    Text(
                      _formatDate(_selectedDate),
                      style: AppTextStyles.bodyBold,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _isToday(_selectedDate) ? 'Today' : _daysAgoText(_selectedDate),
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _dateArrowButton(
              icon: Icons.chevron_right_rounded,
              onTap: () => _changeDate(1),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dateArrowButton({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.primary, size: 24),
      ),
    );
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month && date.day == now.day;
  }

  String _daysAgoText(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);
    final diff = today.difference(target).inDays;
    if (diff == 1) return 'Yesterday';
    if (diff == -1) return 'Tomorrow';
    if (diff > 1) return '$diff days ago';
    if (diff < -1) return 'In ${-diff} days';
    return 'Today';
  }

  Widget _buildSummaryCards(Map<String, int> counts) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _summaryCard('Present', counts['Present'] ?? 0, AppColors.present),
          const SizedBox(width: 8),
          _summaryCard('Absent', counts['Absent'] ?? 0, AppColors.absent),
          const SizedBox(width: 8),
          _summaryCard('Late', counts['Late'] ?? 0, AppColors.late),
          const SizedBox(width: 8),
          _summaryCard('Half Day', counts['Half Day'] ?? 0, AppColors.halfDay),
        ],
      ),
    );
  }

  Widget _summaryCard(String label, int count, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: color.withValues(alpha: 0.25),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.06),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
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
                Flexible(
                  child: Text(
                    label,
                    style: AppTextStyles.overline.copyWith(
                      color: color,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              count.toString(),
              style: AppTextStyles.heading3.copyWith(
                color: color,
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildClassFilter() {
    return SizedBox(
      height: 42,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _classFilters.length,
        itemBuilder: (context, index) {
          final filter = _classFilters[index];
          final isSelected = _selectedClass == filter;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(
                filter,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? Colors.white : AppColors.textSecondary,
                ),
              ),
              selected: isSelected,
              onSelected: (selected) {
                setState(() => _selectedClass = filter);
              },
              selectedColor: AppColors.primary,
              backgroundColor: AppColors.surface,
              side: BorderSide(
                color: isSelected ? AppColors.primary : AppColors.border,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              showCheckmark: false,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStudentList(List<_StudentAttendanceItem> items) {
    if (items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 60),
        child: Center(
          child: Column(
            children: [
              Icon(
                Icons.event_busy_rounded,
                size: 56,
                color: AppColors.textHint.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 12),
              Text(
                'No attendance records',
                style: AppTextStyles.subtitle.copyWith(
                  color: AppColors.textHint,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'No records found for the selected date and class.',
                style: AppTextStyles.caption,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: items.length,
      separatorBuilder: (_, _) => Divider(
        height: 1,
        color: AppColors.divider.withValues(alpha: 0.5),
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        final student = item.student;
        final attendance = item.attendance;

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          child: Row(
            children: [
              ProfileAvatar(
                imageUrl: student.profileImage,
                name: student.name,
                radius: 22,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student.name,
                      style: AppTextStyles.bodyBold,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      student.fullClassName,
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              attendance != null
                  ? StatusBadge.attendance(attendance.status)
                  : Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.textHint.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.textHint.withValues(alpha: 0.2),
                          width: 0.5,
                        ),
                      ),
                      child: Text(
                        'Not Marked',
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textHint,
                        ),
                      ),
                    ),
            ],
          ),
        );
      },
    );
  }
}

class _StudentAttendanceItem {
  final StudentModel student;
  final AttendanceModel? attendance;

  _StudentAttendanceItem({
    required this.student,
    this.attendance,
  });
}
