import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/profile_avatar.dart';
import '../../../data/hardcoded/mock_data.dart';
import '../../../data/models/class_model.dart';
import '../../../data/models/student_model.dart';

class MarkAttendanceScreen extends StatefulWidget {
  const MarkAttendanceScreen({super.key});

  @override
  State<MarkAttendanceScreen> createState() => _MarkAttendanceScreenState();
}

class _MarkAttendanceScreenState extends State<MarkAttendanceScreen> {
  ClassModel? _selectedClass;
  late List<ClassModel> _classes;
  List<StudentModel> _students = [];

  // Map of studentId -> attendance status
  final Map<String, String> _attendanceMap = {};

  final List<String> _statusOptions = ['Present', 'Absent', 'Late', 'Half Day'];
  final Map<String, String> _statusShort = {
    'Present': 'P',
    'Absent': 'A',
    'Late': 'L',
    'Half Day': 'H',
  };

  @override
  void initState() {
    super.initState();
    _classes = MockData.classes;
  }

  void _onClassSelected(ClassModel? cls) {
    if (cls == null) return;
    setState(() {
      _selectedClass = cls;
      _students = MockData.getStudentsByClass(cls.className, cls.section);
      _attendanceMap.clear();
      // Default all to Present
      for (final student in _students) {
        _attendanceMap[student.id] = 'Present';
      }
    });
  }

  void _setStatus(String studentId, String status) {
    setState(() {
      _attendanceMap[studentId] = status;
    });
  }

  void _markAllPresent() {
    setState(() {
      for (final student in _students) {
        _attendanceMap[student.id] = 'Present';
      }
    });
  }

  Map<String, int> get _statusCounts {
    final counts = <String, int>{
      'Present': 0,
      'Absent': 0,
      'Late': 0,
      'Half Day': 0,
    };
    for (final status in _attendanceMap.values) {
      counts[status] = (counts[status] ?? 0) + 1;
    }
    return counts;
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Present':
        return AppColors.present;
      case 'Absent':
        return AppColors.absent;
      case 'Late':
        return AppColors.late;
      case 'Half Day':
        return AppColors.halfDay;
      default:
        return AppColors.textSecondary;
    }
  }

  void _onSave() {
    if (_selectedClass == null || _students.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please select a class first',
            style: GoogleFonts.poppins(),
          ),
          backgroundColor: AppColors.warning,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }
    _showConfirmationDialog();
  }

  void _showConfirmationDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Confirm Attendance',
          style: AppTextStyles.heading3,
        ),
        content: Text(
          'Mark attendance for ${_selectedClass!.fullClassName}?',
          style: AppTextStyles.body,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              'Cancel',
              style: GoogleFonts.poppins(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Attendance marked successfully!',
                    style: GoogleFonts.poppins(color: Colors.white),
                  ),
                  backgroundColor: AppColors.success,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            child: Text(
              'Confirm',
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final counts = _statusCounts;
    final today = DateFormat('EEEE, d MMMM yyyy').format(DateTime.now());

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: CustomAppBar(
        title: 'Mark Attendance',
        showBackButton: true,
        actions: [
          TextButton(
            onPressed: _onSave,
            child: Text(
              'Save',
              style: GoogleFonts.poppins(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Fixed top section
          _buildTopSection(today, counts),
          // Scrollable student list
          Expanded(
            child: _students.isEmpty
                ? _buildEmptyState()
                : _buildStudentList(),
          ),
          // Bottom bar
          if (_students.isNotEmpty) _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildTopSection(String today, Map<String, int> counts) {
    return Container(
      color: AppColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Date display
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.calendar_today_rounded,
                    color: AppColors.primary,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      today,
                      style: AppTextStyles.bodyBold,
                    ),
                    Text(
                      'Today',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.divider),
          // Class selector dropdown
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(10),
                color: AppColors.scaffoldBackground,
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<ClassModel>(
                  value: _selectedClass,
                  isExpanded: true,
                  hint: Text(
                    'Select Class',
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textHint,
                    ),
                  ),
                  icon: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: AppColors.primary,
                  ),
                  items: _classes.map((cls) {
                    return DropdownMenuItem<ClassModel>(
                      value: cls,
                      child: Text(
                        cls.fullClassName,
                        style: AppTextStyles.body,
                      ),
                    );
                  }).toList(),
                  onChanged: _onClassSelected,
                ),
              ),
            ),
          ),
          // Summary counts
          if (_students.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Row(
                children: [
                  _miniCountBadge('Present', counts['Present'] ?? 0, AppColors.present),
                  const SizedBox(width: 8),
                  _miniCountBadge('Absent', counts['Absent'] ?? 0, AppColors.absent),
                  const SizedBox(width: 8),
                  _miniCountBadge('Late', counts['Late'] ?? 0, AppColors.late),
                  const SizedBox(width: 8),
                  _miniCountBadge('Half Day', counts['Half Day'] ?? 0, AppColors.halfDay),
                ],
              ),
            ),
          ],
          const Divider(height: 1, color: AppColors.divider),
        ],
      ),
    );
  }

  Widget _miniCountBadge(String label, int count, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: color.withValues(alpha: 0.2),
            width: 0.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$count',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                label == 'Half Day' ? 'HD' : label.substring(0, 1),
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: color.withValues(alpha: 0.7),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.school_rounded,
            size: 64,
            color: AppColors.textHint.withValues(alpha: 0.4),
          ),
          const SizedBox(height: 16),
          Text(
            'Select a class to begin',
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.textHint,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Choose a class from the dropdown above\nto mark attendance.',
            style: AppTextStyles.caption,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildStudentList() {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 4),
      itemCount: _students.length,
      separatorBuilder: (_, _) => Divider(
        height: 1,
        indent: 16,
        endIndent: 16,
        color: AppColors.divider.withValues(alpha: 0.4),
      ),
      itemBuilder: (context, index) {
        final student = _students[index];
        final currentStatus = _attendanceMap[student.id] ?? 'Present';

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              // Avatar
              ProfileAvatar(
                imageUrl: student.profileImage,
                name: student.name,
                radius: 20,
              ),
              const SizedBox(width: 10),
              // Name and Roll
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student.name,
                      style: AppTextStyles.bodyBold.copyWith(fontSize: 13),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'Roll No: ${student.rollNo}',
                      style: AppTextStyles.caption.copyWith(fontSize: 11),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              // Toggle buttons
              Flexible(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: _statusOptions.map((status) {
                    final isSelected = currentStatus == status;
                    final color = _getStatusColor(status);
                    final shortLabel = _statusShort[status] ?? status[0];

                    return Padding(
                      padding: const EdgeInsets.only(left: 3),
                      child: GestureDetector(
                        onTap: () => _setStatus(student.id, status),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? color
                                : color.withValues(alpha: 0.06),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isSelected
                                  ? color
                                  : color.withValues(alpha: 0.3),
                              width: isSelected ? 1.5 : 1,
                            ),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: color.withValues(alpha: 0.25),
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    ),
                                  ]
                                : [],
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            shortLabel,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: isSelected ? Colors.white : color,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _markAllPresent,
                icon: const Icon(Icons.check_circle_outline_rounded, size: 20),
                label: Text(
                  'Mark All Present',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.present,
                  side: const BorderSide(color: AppColors.present),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _onSave,
                icon: const Icon(Icons.save_rounded, size: 20, color: Colors.white),
                label: Text(
                  'Submit',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  elevation: 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
