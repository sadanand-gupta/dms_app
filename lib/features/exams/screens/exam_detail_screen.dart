import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/custom_card.dart';
import '../../../core/widgets/stat_card.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../data/models/exam_model.dart';

class ExamDetailScreen extends StatelessWidget {
  final ExamModel exam;

  const ExamDetailScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const CustomAppBar(title: 'Exam Details'),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            _buildExamInfoCard(),
            if (exam.results.isNotEmpty) ...[
              const SizedBox(height: 16),
              _buildStatsRow(),
              const SizedBox(height: 16),
              _buildResultsTable(),
            ] else ...[
              const SizedBox(height: 24),
              _buildNoResults(),
            ],
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildExamInfoCard() {
    final isCompleted = exam.date.isBefore(DateTime.now());
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(exam.examName, style: AppTextStyles.heading3, maxLines: 2, overflow: TextOverflow.ellipsis),
              ),
              StatusBadge(
                label: isCompleted ? 'Completed' : 'Upcoming',
                color: isCompleted ? AppColors.success : AppColors.warning,
              ),
            ],
          ),
          const SizedBox(height: 14),
          _infoRow(Icons.category_rounded, 'Type', exam.examType),
          _infoRow(Icons.class_rounded, 'Class', exam.className),
          _infoRow(Icons.menu_book_rounded, 'Subject', exam.subject),
          _infoRow(Icons.calendar_today_rounded, 'Date', DateFormat('d MMMM yyyy').format(exam.date)),
          _infoRow(Icons.score_rounded, 'Total Marks', '${exam.totalMarks.toInt()}'),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.primary),
          const SizedBox(width: 10),
          SizedBox(
            width: 90,
            child: Text(label, style: AppTextStyles.caption),
          ),
          Expanded(
            child: Text(value, style: AppTextStyles.body),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: StatCard(
              icon: Icons.analytics_rounded,
              title: 'Average',
              value: exam.averageMarks.toStringAsFixed(1),
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: StatCard(
              icon: Icons.check_circle_rounded,
              title: 'Pass %',
              value: '${exam.passPercentage.toStringAsFixed(0)}%',
              color: AppColors.success,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: StatCard(
              icon: Icons.arrow_upward_rounded,
              title: 'Highest',
              value: '${exam.highestMarks.toInt()}',
              color: AppColors.secondary,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: StatCard(
              icon: Icons.arrow_downward_rounded,
              title: 'Lowest',
              value: '${exam.lowestMarks.toInt()}',
              color: AppColors.error,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultsTable() {
    final sortedResults = List.of(exam.results)..sort((a, b) => a.rank.compareTo(b.rank));

    Color rankColor(int rank) {
      switch (rank) {
        case 1:
          return const Color(0xFFFFD700); // Gold
        case 2:
          return const Color(0xFFC0C0C0); // Silver
        case 3:
          return const Color(0xFFCD7F32); // Bronze
        default:
          return AppColors.textSecondary;
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text('Results', style: AppTextStyles.heading3.copyWith(fontSize: 18)),
          ),
          Container(
            decoration: BoxDecoration(
              color: AppColors.cardColor,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.06),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                // Table header
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.06),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 50,
                        child: Text('Rank', style: AppTextStyles.label.copyWith(fontWeight: FontWeight.w700)),
                      ),
                      Expanded(
                        child: Text('Student Name', style: AppTextStyles.label.copyWith(fontWeight: FontWeight.w700)),
                      ),
                      SizedBox(
                        width: 60,
                        child: Text('Marks', style: AppTextStyles.label.copyWith(fontWeight: FontWeight.w700), textAlign: TextAlign.center),
                      ),
                      SizedBox(
                        width: 50,
                        child: Text('Grade', style: AppTextStyles.label.copyWith(fontWeight: FontWeight.w700), textAlign: TextAlign.center),
                      ),
                    ],
                  ),
                ),
                // Table rows
                ...sortedResults.map((result) {
                  final isTopThree = result.rank <= 3;
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: isTopThree
                          ? rankColor(result.rank).withValues(alpha: 0.06)
                          : null,
                      border: Border(
                        bottom: BorderSide(color: AppColors.border.withValues(alpha: 0.5)),
                      ),
                    ),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 50,
                          child: Row(
                            children: [
                              if (isTopThree)
                                Icon(
                                  Icons.emoji_events_rounded,
                                  size: 18,
                                  color: rankColor(result.rank),
                                )
                              else
                                const SizedBox(width: 18),
                              const SizedBox(width: 4),
                              Text(
                                '#${result.rank}',
                                style: AppTextStyles.bodyBold.copyWith(
                                  color: isTopThree ? rankColor(result.rank) : AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Text(
                            result.studentName,
                            style: AppTextStyles.body.copyWith(
                              fontWeight: isTopThree ? FontWeight.w600 : FontWeight.w400,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(
                          width: 60,
                          child: Text(
                            '${result.marksObtained.toInt()}/${exam.totalMarks.toInt()}',
                            style: AppTextStyles.bodyBold.copyWith(fontSize: 13),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        SizedBox(
                          width: 50,
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: _gradeColor(result.grade).withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                result.grade,
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: _gradeColor(result.grade),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _gradeColor(String grade) {
    if (grade.startsWith('A')) return AppColors.success;
    if (grade.startsWith('B')) return AppColors.info;
    if (grade.startsWith('C')) return AppColors.warning;
    return AppColors.error;
  }

  Widget _buildNoResults() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomCard(
        margin: EdgeInsets.zero,
        child: Column(
          children: [
            Icon(Icons.hourglass_empty_rounded, size: 48, color: AppColors.textHint),
            const SizedBox(height: 12),
            Text('Results Not Available', style: AppTextStyles.subtitle),
            const SizedBox(height: 4),
            Text(
              'Results will be published after the exam.',
              style: AppTextStyles.caption,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
