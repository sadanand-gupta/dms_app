import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/search_bar_widget.dart';
import '../../../core/widgets/profile_avatar.dart';
import '../../../core/widgets/custom_card.dart';
import '../../../core/routes/app_routes.dart';
import '../../../data/hardcoded/mock_data.dart';
import '../../../data/models/teacher_model.dart';

class TeacherListScreen extends StatefulWidget {
  const TeacherListScreen({super.key});

  @override
  State<TeacherListScreen> createState() => _TeacherListScreenState();
}

class _TeacherListScreenState extends State<TeacherListScreen> {
  String _searchQuery = '';
  String _selectedDepartment = 'All';

  final List<String> _departments = [
    'All',
    'Science',
    'Mathematics',
    'English',
    'Hindi',
    'Social Studies',
    'Commerce',
    'Computer Science',
    'Physical Education',
  ];

  List<TeacherModel> get _filteredTeachers {
    var teachers = MockData.teachers;

    if (_selectedDepartment != 'All') {
      teachers = teachers.where((t) => t.department == _selectedDepartment).toList();
    }

    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      teachers = teachers.where((t) {
        return t.name.toLowerCase().contains(query) ||
            t.designation.toLowerCase().contains(query) ||
            t.department.toLowerCase().contains(query) ||
            t.subjects.any((s) => s.toLowerCase().contains(query));
      }).toList();
    }

    return teachers;
  }

  @override
  Widget build(BuildContext context) {
    final teachers = _filteredTeachers;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const CustomAppBar(title: 'Teachers'),
      body: Column(
        children: [
          SearchBarWidget(
            hintText: 'Search teachers...',
            onChanged: (val) => setState(() => _searchQuery = val),
            showFilter: false,
          ),
          _buildDepartmentFilter(),
          const SizedBox(height: 8),
          Expanded(
            child: teachers.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off_rounded, size: 56, color: AppColors.textHint),
                        const SizedBox(height: 12),
                        Text('No teachers found', style: AppTextStyles.subtitle),
                      ],
                    ),
                  )
                : ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 16),
                    itemCount: teachers.length,
                    itemBuilder: (context, index) {
                      return _buildTeacherCard(teachers[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildDepartmentFilter() {
    return SizedBox(
      height: 42,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: _departments.length,
        itemBuilder: (context, index) {
          final dept = _departments[index];
          final selected = dept == _selectedDepartment;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: FilterChip(
              label: Text(dept),
              selected: selected,
              onSelected: (val) => setState(() => _selectedDepartment = dept),
              selectedColor: AppColors.primary,
              labelStyle: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: selected ? Colors.white : AppColors.textPrimary,
              ),
              backgroundColor: AppColors.surface,
              side: BorderSide(color: selected ? AppColors.primary : AppColors.border),
              showCheckmark: false,
              padding: const EdgeInsets.symmetric(horizontal: 4),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTeacherCard(TeacherModel teacher) {
    return CustomCard(
      onTap: () => Navigator.pushNamed(
        context,
        AppRoutes.teacherDetail,
        arguments: teacher,
      ),
      child: Row(
        children: [
          ProfileAvatar(
            imageUrl: teacher.profileImage,
            name: teacher.name,
            radius: 28,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(teacher.name, style: AppTextStyles.bodyBold),
                const SizedBox(height: 2),
                Text(
                  '${teacher.designation} | ${teacher.department}',
                  style: AppTextStyles.caption,
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: teacher.subjects.map((s) {
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        s,
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primary,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 4),
                Text(
                  '${teacher.experience} years experience',
                  style: AppTextStyles.overline,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.phone_rounded, color: AppColors.primary, size: 20),
            style: IconButton.styleFrom(
              backgroundColor: AppColors.primary.withValues(alpha: 0.08),
            ),
          ),
        ],
      ),
    );
  }
}
