import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/custom_card.dart';
import '../../../data/hardcoded/mock_data.dart';
import '../../../data/models/class_model.dart';
import '../../../data/models/student_model.dart';

class AttendanceReportScreen extends StatefulWidget {
  const AttendanceReportScreen({super.key});

  @override
  State<AttendanceReportScreen> createState() => _AttendanceReportScreenState();
}

class _AttendanceReportScreenState extends State<AttendanceReportScreen> {
  DateTime _fromDate = DateTime.now().subtract(const Duration(days: 30));
  DateTime _toDate = DateTime.now();
  ClassModel? _selectedClass;
  late List<ClassModel> _classes;

  @override
  void initState() {
    super.initState();
    _classes = MockData.classes;
  }

  Future<void> _pickDate({required bool isFrom}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isFrom ? _fromDate : _toDate,
      firstDate: DateTime(2025, 1, 1),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              surface: AppColors.surface,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        if (isFrom) {
          _fromDate = picked;
          if (_fromDate.isAfter(_toDate)) {
            _toDate = _fromDate;
          }
        } else {
          _toDate = picked;
          if (_toDate.isBefore(_fromDate)) {
            _fromDate = _toDate;
          }
        }
      });
    }
  }

  List<StudentModel> get _filteredStudents {
    if (_selectedClass == null) return MockData.students;
    return MockData.getStudentsByClass(
      _selectedClass!.className,
      _selectedClass!.section,
    );
  }

  // Compute stats from mock data
  int get _totalWorkingDays {
    // Count weekdays between _fromDate and _toDate
    int count = 0;
    DateTime current = _fromDate;
    while (!current.isAfter(_toDate)) {
      if (current.weekday != DateTime.sunday) {
        count++;
      }
      current = current.add(const Duration(days: 1));
    }
    return count;
  }

  double get _averageAttendance {
    final students = _filteredStudents;
    if (students.isEmpty) return 0;
    return students.fold(0.0, (sum, s) => sum + s.attendancePercentage) /
        students.length;
  }

  double get _highestAttendance {
    final students = _filteredStudents;
    if (students.isEmpty) return 0;
    return students
        .map((s) => s.attendancePercentage)
        .reduce((a, b) => a > b ? a : b);
  }

  double get _lowestAttendance {
    final students = _filteredStudents;
    if (students.isEmpty) return 0;
    return students
        .map((s) => s.attendancePercentage)
        .reduce((a, b) => a < b ? a : b);
  }

  List<StudentModel> get _sortedStudents {
    final students = List<StudentModel>.from(_filteredStudents);
    students.sort((a, b) => b.attendancePercentage.compareTo(a.attendancePercentage));
    return students;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const CustomAppBar(
        title: 'Attendance Report',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            // Date Range Selector
            _buildDateRangeSelector(),
            const SizedBox(height: 12),
            // Class Filter
            _buildClassFilter(),
            const SizedBox(height: 12),
            // Overall Stats
            _buildOverallStats(),
            const SizedBox(height: 16),
            // Monthly Chart
            _buildMonthlyChart(),
            const SizedBox(height: 16),
            // Student-wise Table
            _buildStudentTable(),
            const SizedBox(height: 16),
            // Export Button
            _buildExportButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildDateRangeSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(14),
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
          children: [
            Expanded(child: _datePicker('From', _fromDate, isFrom: true)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Icon(
                Icons.arrow_forward_rounded,
                color: AppColors.textHint.withValues(alpha: 0.5),
                size: 20,
              ),
            ),
            Expanded(child: _datePicker('To', _toDate, isFrom: false)),
          ],
        ),
      ),
    );
  }

  Widget _datePicker(String label, DateTime date, {required bool isFrom}) {
    return GestureDetector(
      onTap: () => _pickDate(isFrom: isFrom),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(10),
          color: AppColors.scaffoldBackground,
        ),
        child: Row(
          children: [
            Icon(
              Icons.calendar_today_rounded,
              size: 16,
              color: AppColors.primary.withValues(alpha: 0.7),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: AppTextStyles.overline.copyWith(
                      color: AppColors.textHint,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    DateFormat('dd MMM yyyy').format(date),
                    style: AppTextStyles.bodyBold.copyWith(fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildClassFilter() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(10),
          color: AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<ClassModel?>(
            value: _selectedClass,
            isExpanded: true,
            hint: Text(
              'All Classes',
              style: AppTextStyles.body,
            ),
            icon: const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: AppColors.primary,
            ),
            items: [
              DropdownMenuItem<ClassModel?>(
                value: null,
                child: Text('All Classes', style: AppTextStyles.body),
              ),
              ..._classes.map((cls) {
                return DropdownMenuItem<ClassModel?>(
                  value: cls,
                  child: Text(cls.fullClassName, style: AppTextStyles.body),
                );
              }),
            ],
            onChanged: (cls) {
              setState(() => _selectedClass = cls);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildOverallStats() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _statCard(
                  'Total Working\nDays',
                  _totalWorkingDays.toString(),
                  Icons.calendar_month_rounded,
                  AppColors.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _statCard(
                  'Average\nAttendance',
                  '${_averageAttendance.toStringAsFixed(1)}%',
                  Icons.pie_chart_rounded,
                  AppColors.secondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _statCard(
                  'Highest\nAttendance',
                  '${_highestAttendance.toStringAsFixed(1)}%',
                  Icons.trending_up_rounded,
                  AppColors.present,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _statCard(
                  'Lowest\nAttendance',
                  '${_lowestAttendance.toStringAsFixed(1)}%',
                  Icons.trending_down_rounded,
                  AppColors.absent,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: AppTextStyles.statValue.copyWith(
              color: color,
              fontSize: 22,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: AppTextStyles.caption.copyWith(fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthlyChart() {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul'];
    final values = [92.0, 88.0, 95.0, 90.0, 87.0, 93.0, 91.0];
    final maxValue = 100.0;
    final barMaxHeight = 120.0;

    return CustomCard(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Icon(
                  Icons.bar_chart_rounded,
                  color: AppColors.primary,
                  size: 18,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Monthly Attendance',
                style: AppTextStyles.bodyBold.copyWith(fontSize: 15),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: barMaxHeight + 50,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(months.length, (index) {
                final percentage = values[index];
                final barHeight = (percentage / maxValue) * barMaxHeight;
                final color = percentage >= 90
                    ? AppColors.present
                    : percentage >= 80
                        ? AppColors.warning
                        : AppColors.absent;

                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          '${percentage.toInt()}%',
                          style: GoogleFonts.poppins(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            color: color,
                          ),
                        ),
                        const SizedBox(height: 4),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 500),
                          height: barHeight,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                color,
                                color.withValues(alpha: 0.6),
                              ],
                            ),
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(6),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: color.withValues(alpha: 0.2),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          months[index],
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStudentTable() {
    final students = _sortedStudents;

    return CustomCard(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
      padding: const EdgeInsets.all(0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Icon(
                    Icons.people_alt_rounded,
                    color: AppColors.secondary,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Student-wise Attendance',
                  style: AppTextStyles.bodyBold.copyWith(fontSize: 15),
                ),
                const Spacer(),
                Text(
                  '${students.length} students',
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.divider),
          // Header row
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            color: AppColors.scaffoldBackground,
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    'Student',
                    style: AppTextStyles.overline.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textSecondary,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'Class',
                    style: AppTextStyles.overline.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textSecondary,
                      letterSpacing: 0.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'Present',
                    style: AppTextStyles.overline.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textSecondary,
                      letterSpacing: 0.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    'Absent',
                    style: AppTextStyles.overline.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textSecondary,
                      letterSpacing: 0.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 60, child: Text('')),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.divider),
          // Student rows
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: students.length,
            separatorBuilder: (_, _) => Divider(
              height: 1,
              color: AppColors.divider.withValues(alpha: 0.5),
            ),
            itemBuilder: (context, index) {
              final student = students[index];
              final totalDays = _totalWorkingDays;
              final presentDays =
                  (student.attendancePercentage / 100 * totalDays).round();
              final absentDays = totalDays - presentDays;
              final isLow = student.attendancePercentage < 75;

              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                color: isLow
                    ? AppColors.errorLight.withValues(alpha: 0.3)
                    : null,
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text(
                        student.name,
                        style: AppTextStyles.body.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: isLow
                              ? AppColors.error
                              : AppColors.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        student.fullClassName,
                        style: AppTextStyles.caption.copyWith(fontSize: 10),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        presentDays.toString(),
                        style: AppTextStyles.body.copyWith(
                          fontSize: 12,
                          color: AppColors.present,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        absentDays.toString(),
                        style: AppTextStyles.body.copyWith(
                          fontSize: 12,
                          color: AppColors.absent,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(
                      width: 60,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: isLow
                              ? AppColors.absent.withValues(alpha: 0.1)
                              : AppColors.present.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${student.attendancePercentage.toStringAsFixed(1)}%',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: isLow
                                ? AppColors.absent
                                : AppColors.present,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildExportButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Report exported successfully!',
                  style: GoogleFonts.poppins(color: Colors.white),
                ),
                backgroundColor: AppColors.success,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          },
          icon: const Icon(Icons.download_rounded, color: Colors.white),
          label: Text(
            'Export Report',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
          ),
        ),
      ),
    );
  }
}
