import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/search_bar_widget.dart';
import '../../../core/widgets/student_list_tile.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../../data/hardcoded/mock_data.dart';
import '../../../data/models/student_model.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedClassFilter = 'All';

  List<String> get _classFilterOptions {
    final Set<String> classSet = {};
    for (final student in MockData.students) {
      classSet.add(student.fullClassName);
    }
    final sorted = classSet.toList()..sort();
    return ['All', ...sorted];
  }

  List<StudentModel> get _filteredStudents {
    var students = MockData.students.toList();

    // Apply class filter
    if (_selectedClassFilter != 'All') {
      students = students
          .where((s) => s.fullClassName == _selectedClassFilter)
          .toList();
    }

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      students = students
          .where((s) => s.name.toLowerCase().contains(query))
          .toList();
    }

    return students;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredStudents = _filteredStudents;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Students',
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.add_rounded,
                color: AppColors.primary,
                size: 20,
              ),
            ),
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.addStudent),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          SearchBarWidget(
            controller: _searchController,
            hintText: 'Search students by name...',
            showFilter: false,
            onChanged: (value) {
              setState(() => _searchQuery = value);
            },
          ),

          // Class filter chips
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _classFilterOptions.length,
              itemBuilder: (context, index) {
                final filter = _classFilterOptions[index];
                final isSelected = filter == _selectedClassFilter;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(filter),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedClassFilter = selected ? filter : 'All';
                      });
                    },
                    selectedColor: AppColors.primary.withValues(alpha: 0.15),
                    checkmarkColor: AppColors.primary,
                    backgroundColor: AppColors.surface,
                    side: BorderSide(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.border,
                    ),
                    labelStyle: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.textSecondary,
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 4, vertical: 0),
                    visualDensity: VisualDensity.compact,
                  ),
                );
              },
            ),
          ),

          // Student count label
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Text(
                  'Showing ${filteredStudents.length} students',
                  style: AppTextStyles.caption.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // Student list
          Expanded(
            child: filteredStudents.isEmpty
                ? EmptyStateWidget(
                    icon: Icons.person_search_rounded,
                    title: 'No Students Found',
                    message:
                        'Try adjusting your search or filter criteria.',
                  )
                : ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 80),
                    itemCount: filteredStudents.length,
                    itemBuilder: (context, index) {
                      final student = filteredStudents[index];
                      return StudentListTile(
                        name: student.name,
                        className: student.fullClassName,
                        profileImage: student.profileImage,
                        status: student.status,
                        subtitle:
                            '${student.fullClassName} | Roll No: ${student.rollNo}',
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.studentDetail,
                            arguments: student,
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, AppRoutes.addStudent),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add_rounded, color: Colors.white),
      ),
    );
  }
}
