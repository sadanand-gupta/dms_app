import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/custom_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../../core/routes/app_routes.dart';
import '../../../data/hardcoded/mock_data.dart';
import '../../../data/models/exam_model.dart';

class ExamListScreen extends StatefulWidget {
  const ExamListScreen({super.key});

  @override
  State<ExamListScreen> createState() => _ExamListScreenState();
}

class _ExamListScreenState extends State<ExamListScreen> {
  String _filter = 'All';

  List<ExamModel> get _filteredExams {
    final exams = MockData.exams;
    final now = DateTime.now();
    switch (_filter) {
      case 'Upcoming':
        return exams.where((e) => e.date.isAfter(now)).toList();
      case 'Completed':
        return exams.where((e) => e.date.isBefore(now)).toList();
      default:
        return exams;
    }
  }

  @override
  Widget build(BuildContext context) {
    final exams = _filteredExams;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const CustomAppBar(title: 'Exams'),
      body: Column(
        children: [
          _buildFilterChips(),
          const SizedBox(height: 8),
          Expanded(
            child: exams.isEmpty
                ? const EmptyStateWidget(
                    icon: Icons.quiz_rounded,
                    title: 'No Exams Found',
                    message: 'No exams match the selected filter.',
                  )
                : ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 16),
                    itemCount: exams.length,
                    itemBuilder: (context, index) => _buildExamCard(exams[index]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    final filters = ['All', 'Upcoming', 'Completed'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: filters.map((f) {
          final selected = f == _filter;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(f),
              selected: selected,
              onSelected: (_) => setState(() => _filter = f),
              selectedColor: AppColors.primary,
              labelStyle: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: selected ? Colors.white : AppColors.textPrimary,
              ),
              backgroundColor: AppColors.surface,
              side: BorderSide(color: selected ? AppColors.primary : AppColors.border),
              showCheckmark: false,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildExamCard(ExamModel exam) {
    final isCompleted = exam.date.isBefore(DateTime.now());
    final hasResults = exam.results.isNotEmpty;

    return CustomCard(
      onTap: () => Navigator.pushNamed(
        context,
        AppRoutes.examDetail,
        arguments: exam,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isCompleted
                      ? AppColors.successLight
                      : AppColors.warningLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Text(
                      DateFormat('dd').format(exam.date),
                      style: AppTextStyles.bodyBold.copyWith(
                        color: isCompleted ? AppColors.success : AppColors.warning,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      DateFormat('MMM').format(exam.date),
                      style: AppTextStyles.overline.copyWith(
                        color: isCompleted ? AppColors.success : AppColors.warning,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(exam.examName, style: AppTextStyles.bodyBold, maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        StatusBadge(label: exam.examType, color: AppColors.info),
                        const SizedBox(width: 8),
                        Text(exam.className, style: AppTextStyles.caption),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${exam.subject} | ${exam.totalMarks.toInt()} marks',
                      style: AppTextStyles.caption,
                    ),
                  ],
                ),
              ),
              if (isCompleted && hasResults)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Results',
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                )
              else if (isCompleted)
                const Icon(Icons.check_circle_rounded, color: AppColors.success)
              else
                const Icon(Icons.schedule_rounded, color: AppColors.warning),
            ],
          ),
        ],
      ),
    );
  }
}
