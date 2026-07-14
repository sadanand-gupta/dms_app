import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../core/widgets/empty_state_widget.dart';
import '../../../data/hardcoded/mock_data.dart';
import '../../../data/models/announcement_model.dart';

class AnnouncementListScreen extends StatefulWidget {
  const AnnouncementListScreen({super.key});

  @override
  State<AnnouncementListScreen> createState() => _AnnouncementListScreenState();
}

class _AnnouncementListScreenState extends State<AnnouncementListScreen> {
  String _filter = 'All';

  List<AnnouncementModel> get _filteredAnnouncements {
    final announcements = MockData.announcements;
    if (_filter == 'All') return announcements;
    return announcements.where((a) => a.priority == _filter).toList();
  }

  @override
  Widget build(BuildContext context) {
    final announcements = _filteredAnnouncements;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: CustomAppBar(
        title: 'Announcements',
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.add_rounded, color: AppColors.primary),
            tooltip: 'New Announcement',
          ),
        ],
      ),
      body: Column(
        children: [
          _buildFilterChips(),
          const SizedBox(height: 4),
          Expanded(
            child: announcements.isEmpty
                ? const EmptyStateWidget(
                    icon: Icons.campaign_rounded,
                    title: 'No Announcements',
                    message: 'No announcements match the selected filter.',
                  )
                : ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 16),
                    itemCount: announcements.length,
                    itemBuilder: (context, index) =>
                        _buildAnnouncementCard(announcements[index]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    final filters = ['All', 'Important', 'Urgent', 'Normal'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: filters.map((f) {
          final selected = f == _filter;
          Color chipColor;
          switch (f) {
            case 'Urgent':
              chipColor = AppColors.error;
              break;
            case 'Important':
              chipColor = AppColors.warning;
              break;
            case 'Normal':
              chipColor = AppColors.info;
              break;
            default:
              chipColor = AppColors.primary;
          }
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(f),
              selected: selected,
              onSelected: (_) => setState(() => _filter = f),
              selectedColor: chipColor,
              labelStyle: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: selected ? Colors.white : AppColors.textPrimary,
              ),
              backgroundColor: AppColors.surface,
              side: BorderSide(color: selected ? chipColor : AppColors.border),
              showCheckmark: false,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAnnouncementCard(AnnouncementModel announcement) {
    Color priorityColor;
    switch (announcement.priority) {
      case 'Urgent':
        priorityColor = AppColors.error;
        break;
      case 'Important':
        priorityColor = AppColors.warning;
        break;
      default:
        priorityColor = AppColors.info;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: InkWell(
        onTap: () => _showAnnouncementDetail(announcement),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.cardColor,
            borderRadius: BorderRadius.circular(12),
            border: announcement.isUrgent
                ? Border.all(color: AppColors.error.withValues(alpha: 0.3))
                : null,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.06),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IntrinsicHeight(
            child: Row(
              children: [
                // Left color bar for urgent
                if (announcement.isUrgent)
                  Container(
                    width: 4,
                    decoration: BoxDecoration(
                      color: AppColors.error,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        bottomLeft: Radius.circular(12),
                      ),
                    ),
                  ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            // Priority dot
                            Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: priorityColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            StatusBadge.priority(announcement.priority),
                            const Spacer(),
                            Text(
                              DateFormat('d MMM yyyy').format(announcement.date),
                              style: AppTextStyles.overline,
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          announcement.title,
                          style: AppTextStyles.bodyBold.copyWith(fontSize: 15),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          announcement.message,
                          style: AppTextStyles.caption.copyWith(height: 1.4),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Icon(Icons.person_rounded, size: 14, color: AppColors.textHint),
                            const SizedBox(width: 4),
                            Text(announcement.postedBy, style: AppTextStyles.overline),
                            const Spacer(),
                            Icon(Icons.group_rounded, size: 14, color: AppColors.textHint),
                            const SizedBox(width: 4),
                            Text(announcement.targetAudience, style: AppTextStyles.overline),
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
      ),
    );
  }

  void _showAnnouncementDetail(AnnouncementModel announcement) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.6,
          minChildSize: 0.3,
          maxChildSize: 0.85,
          expand: false,
          builder: (context, scrollController) {
            return SingleChildScrollView(
              controller: scrollController,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.border,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      StatusBadge.priority(announcement.priority),
                      const Spacer(),
                      Text(
                        DateFormat('d MMMM yyyy').format(announcement.date),
                        style: AppTextStyles.caption,
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(announcement.title, style: AppTextStyles.heading2),
                  const SizedBox(height: 16),
                  Text(
                    announcement.message,
                    style: AppTextStyles.body.copyWith(height: 1.6, color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.person_rounded, size: 16, color: AppColors.textHint),
                      const SizedBox(width: 6),
                      Text('Posted by: ', style: AppTextStyles.caption),
                      Text(announcement.postedBy, style: AppTextStyles.bodyBold.copyWith(fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.group_rounded, size: 16, color: AppColors.textHint),
                      const SizedBox(width: 6),
                      Text('Target: ', style: AppTextStyles.caption),
                      Text(announcement.targetAudience, style: AppTextStyles.bodyBold.copyWith(fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
