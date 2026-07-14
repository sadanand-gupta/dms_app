import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_images.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/widgets/stat_card.dart';
import '../../../core/widgets/custom_card.dart';
import '../../../core/widgets/profile_avatar.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../core/widgets/section_header.dart';
import '../../../data/hardcoded/mock_data.dart';
import '../../../data/models/fee_model.dart';
import '../../../data/models/event_model.dart';
import '../../../data/models/announcement_model.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int _currentIndex = 0;

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning,';
    if (hour < 17) return 'Good Afternoon,';
    return 'Good Evening,';
  }

  String get _formattedDate {
    return DateFormat('EEEE, d MMMM yyyy').format(DateTime.now());
  }

  String _formatCurrency(double amount) {
    if (amount >= 100000) {
      return '${(amount / 100000).toStringAsFixed(1)}L';
    }
    return NumberFormat.compact().format(amount);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: _currentIndex == 0
          ? _buildDashboardBody()
          : _currentIndex == 1
              ? _buildStudentsPlaceholder()
              : _currentIndex == 2
                  ? _buildAttendancePlaceholder()
                  : _buildMorePlaceholder(),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.surface,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.menu_rounded, color: AppColors.textPrimary),
        onPressed: () {},
      ),
      title: Text(
        'Dashboard',
        style: AppTextStyles.heading3,
      ),
      actions: [
        Stack(
          children: [
            IconButton(
              icon: const Icon(
                Icons.notifications_outlined,
                color: AppColors.textPrimary,
                size: 26,
              ),
              onPressed: () {},
            ),
            Positioned(
              right: 8,
              top: 8,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: AppColors.error,
                  shape: BoxShape.circle,
                ),
                constraints: const BoxConstraints(
                  minWidth: 18,
                  minHeight: 18,
                ),
                child: Text(
                  '3',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(width: 4),
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: ProfileAvatar(
            imageUrl: AppImages.teacher1,
            name: 'Dr. Rajesh Kumar',
            radius: 18,
            onTap: () => Navigator.pushNamed(context, AppRoutes.profile),
          ),
        ),
      ],
    );
  }

  Widget _buildDashboardBody() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildGreetingSection(),
          const SizedBox(height: 16),
          _buildStatCards(),
          const SizedBox(height: 20),
          _buildAttendanceOverview(),
          const SizedBox(height: 20),
          _buildRecentFeeCollection(),
          const SizedBox(height: 20),
          _buildUpcomingEvents(),
          const SizedBox(height: 20),
          _buildRecentAnnouncements(),
          const SizedBox(height: 20),
          _buildQuickActions(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  // ───────────────────────── GREETING ─────────────────────────

  Widget _buildGreetingSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _greeting,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'Dr. Rajesh Kumar',
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(
                Icons.calendar_today_rounded,
                color: Colors.white.withValues(alpha: 0.7),
                size: 14,
              ),
              const SizedBox(width: 6),
              Text(
                _formattedDate,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ───────────────────────── STAT CARDS ─────────────────────────

  Widget _buildStatCards() {
    final totalFees = MockData.totalFeesCollected;
    final attendancePct = MockData.overallAttendancePercentage;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.45,
        children: [
          StatCard(
            icon: Icons.people,
            title: 'Total Students',
            value: '${MockData.totalStudents}',
            subtitle: '+12 this month',
            color: AppColors.primary,
            onTap: () => Navigator.pushNamed(context, AppRoutes.studentList),
          ),
          StatCard(
            icon: Icons.school,
            title: 'Total Teachers',
            value: '${MockData.totalTeachers}',
            subtitle: '${MockData.totalClasses} classes',
            color: AppColors.secondary,
            onTap: () => Navigator.pushNamed(context, AppRoutes.teacherList),
          ),
          StatCard(
            icon: Icons.account_balance_wallet,
            title: 'Fee Collection',
            value: '\u20B9${_formatCurrency(totalFees)}',
            subtitle: '\u20B9${_formatCurrency(MockData.totalFeesPending)} pending',
            color: AppColors.success,
            onTap: () => Navigator.pushNamed(context, AppRoutes.feeList),
          ),
          StatCard(
            icon: Icons.fact_check,
            title: 'Attendance',
            value: '${attendancePct.toStringAsFixed(1)}%',
            subtitle: '${MockData.activeStudents} active',
            color: AppColors.warning,
            onTap: () => Navigator.pushNamed(context, AppRoutes.attendanceList),
          ),
        ],
      ),
    );
  }

  // ───────────────────────── ATTENDANCE OVERVIEW ─────────────────────────

  Widget _buildAttendanceOverview() {
    final records = MockData.attendanceRecords;
    final now = DateTime.now();
    final todayRecords = records.where((a) =>
        a.date.year == now.year &&
        a.date.month == now.month &&
        a.date.day == now.day);

    final presentCount =
        todayRecords.where((a) => a.status == 'Present').length;
    final absentCount =
        todayRecords.where((a) => a.status == 'Absent').length;
    final lateCount =
        todayRecords.where((a) => a.status == 'Late').length;
    final total = todayRecords.length;

    // If no records for today, use reasonable defaults from overall data
    final displayPresent = total > 0 ? presentCount : 22;
    final displayAbsent = total > 0 ? absentCount : 5;
    final displayLate = total > 0 ? lateCount : 3;
    final displayTotal =
        total > 0 ? total : (displayPresent + displayAbsent + displayLate);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Attendance Overview',
          actionText: 'Details',
          onActionTap: () =>
              Navigator.pushNamed(context, AppRoutes.attendanceList),
        ),
        CustomCard(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Today's Attendance",
                    style: AppTextStyles.bodyBold,
                  ),
                  Text(
                    '$displayTotal students',
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Horizontal bar
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: SizedBox(
                  height: 14,
                  child: Row(
                    children: [
                      if (displayPresent > 0)
                        Expanded(
                          flex: displayPresent,
                          child: Container(color: AppColors.present),
                        ),
                      if (displayAbsent > 0)
                        Expanded(
                          flex: displayAbsent,
                          child: Container(color: AppColors.absent),
                        ),
                      if (displayLate > 0)
                        Expanded(
                          flex: displayLate,
                          child: Container(color: AppColors.late),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _attendanceLegend(
                    AppColors.present,
                    'Present',
                    displayPresent,
                  ),
                  _attendanceLegend(
                    AppColors.absent,
                    'Absent',
                    displayAbsent,
                  ),
                  _attendanceLegend(
                    AppColors.late,
                    'Late',
                    displayLate,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _attendanceLegend(Color color, String label, int count) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          '$label ($count)',
          style: AppTextStyles.caption.copyWith(fontSize: 11),
        ),
      ],
    );
  }

  // ───────────────────────── RECENT FEE COLLECTION ─────────────────────────

  Widget _buildRecentFeeCollection() {
    final recentFees = MockData.feeRecords
        .where((f) => f.paidDate != null)
        .toList()
      ..sort((a, b) => b.paidDate!.compareTo(a.paidDate!));
    final displayFees = recentFees.take(5).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Recent Fee Collection',
          actionText: 'View All',
          onActionTap: () => Navigator.pushNamed(context, AppRoutes.feeList),
        ),
        CustomCard(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
          child: Column(
            children: displayFees.map((fee) => _buildFeeListTile(fee)).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildFeeListTile(FeeModel fee) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.success.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.receipt_long_rounded,
              color: AppColors.success,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fee.studentName,
                  style: AppTextStyles.bodyBold,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  '${fee.feeType} \u2022 ${fee.paidDate != null ? DateFormat('dd MMM yyyy').format(fee.paidDate!) : ''}',
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  '\u20B9${NumberFormat('#,##,###').format(fee.amount)}',
                  style: AppTextStyles.bodyBold.copyWith(
                    color: AppColors.success,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              StatusBadge.fee(fee.status),
            ],
          ),
        ],
      ),
    );
  }

  // ───────────────────────── UPCOMING EVENTS ─────────────────────────

  Widget _buildUpcomingEvents() {
    final upcomingEvents = MockData.events
        .where((e) => e.date.isAfter(DateTime.now()))
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Upcoming Events',
          actionText: 'View All',
          onActionTap: () => Navigator.pushNamed(context, AppRoutes.eventList),
        ),
        SizedBox(
          height: 185,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: upcomingEvents.length,
            itemBuilder: (context, index) {
              return _buildEventCard(upcomingEvents[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildEventCard(EventModel event) {
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = (screenWidth * 0.55).clamp(180.0, 220.0);
    return Container(
      width: cardWidth,
      margin: const EdgeInsets.only(right: 12),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(12)),
            child: CachedNetworkImage(
              imageUrl: event.imageUrl,
              height: 95,
              width: double.infinity,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                height: 95,
                color: AppColors.shimmerBase,
              ),
              errorWidget: (context, url, error) => Container(
                height: 95,
                color: AppColors.primary.withValues(alpha: 0.1),
                child: const Icon(Icons.event, color: AppColors.primary),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.title,
                  style: AppTextStyles.bodyBold.copyWith(fontSize: 13),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_rounded,
                      size: 12,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      DateFormat('dd MMM yyyy').format(event.date),
                      style: AppTextStyles.caption.copyWith(fontSize: 11),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────── RECENT ANNOUNCEMENTS ─────────────────────────

  Widget _buildRecentAnnouncements() {
    final announcements = MockData.announcements.take(3).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Recent Announcements',
          actionText: 'View All',
          onActionTap: () =>
              Navigator.pushNamed(context, AppRoutes.announcementList),
        ),
        ...announcements
            .map((announcement) => _buildAnnouncementCard(announcement)),
      ],
    );
  }

  Widget _buildAnnouncementCard(AnnouncementModel announcement) {
    return CustomCard(
      onTap: () {},
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  announcement.title,
                  style: AppTextStyles.bodyBold,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              StatusBadge.priority(announcement.priority),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            announcement.message,
            style: AppTextStyles.caption,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                Icons.access_time_rounded,
                size: 13,
                color: AppColors.textHint,
              ),
              const SizedBox(width: 4),
              Text(
                DateFormat('dd MMM yyyy').format(announcement.date),
                style: AppTextStyles.overline,
              ),
              const Spacer(),
              Icon(
                Icons.person_outline_rounded,
                size: 13,
                color: AppColors.textHint,
              ),
              const SizedBox(width: 4),
              Text(
                announcement.postedBy,
                style: AppTextStyles.overline,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ───────────────────────── QUICK ACTIONS ─────────────────────────

  Widget _buildQuickActions() {
    final actions = [
      _QuickAction(
        icon: Icons.person_add_rounded,
        label: 'Add Student',
        color: AppColors.primary,
        onTap: () => Navigator.pushNamed(context, AppRoutes.addStudent),
      ),
      _QuickAction(
        icon: Icons.fact_check_rounded,
        label: 'Mark Attendance',
        color: AppColors.secondary,
        onTap: () => Navigator.pushNamed(context, AppRoutes.markAttendance),
      ),
      _QuickAction(
        icon: Icons.payments_rounded,
        label: 'Collect Fee',
        color: AppColors.success,
        onTap: () => Navigator.pushNamed(context, AppRoutes.collectFee),
      ),
      _QuickAction(
        icon: Icons.assessment_rounded,
        label: 'View Results',
        color: AppColors.accent,
        onTap: () => Navigator.pushNamed(context, AppRoutes.examList),
      ),
      _QuickAction(
        icon: Icons.schedule_rounded,
        label: 'Timetable',
        color: AppColors.info,
        onTap: () => Navigator.pushNamed(context, AppRoutes.timetableView),
      ),
      _QuickAction(
        icon: Icons.campaign_rounded,
        label: 'Send Notice',
        color: AppColors.error,
        onTap: () => Navigator.pushNamed(context, AppRoutes.announcementList),
      ),
      _QuickAction(
        icon: Icons.groups_rounded,
        label: 'Teachers',
        color: AppColors.primaryDark,
        onTap: () => Navigator.pushNamed(context, AppRoutes.teacherList),
      ),
      _QuickAction(
        icon: Icons.bar_chart_rounded,
        label: 'Reports',
        color: AppColors.secondaryDark,
        onTap: () => Navigator.pushNamed(context, AppRoutes.attendanceReport),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Quick Actions',
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount = constraints.maxWidth < 320 ? 3 : 4;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.85,
                ),
                itemCount: actions.length,
                itemBuilder: (context, index) {
                  final action = actions[index];
                  return _buildQuickActionItem(action);
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActionItem(_QuickAction action) {
    return InkWell(
      onTap: action.onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: action.color.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              action.icon,
              color: action.color,
              size: 24,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            action.label,
            style: AppTextStyles.caption.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // ───────────────────────── PLACEHOLDER TAB BODIES ─────────────────────────

  Widget _buildStudentsPlaceholder() {
    // Navigate directly to the student list
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.pushNamed(context, AppRoutes.studentList);
    });
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildAttendancePlaceholder() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.pushNamed(context, AppRoutes.attendanceList);
    });
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildMorePlaceholder() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SizedBox(height: 8),
        _buildMoreOption(Icons.person_outline, 'My Profile', () =>
            Navigator.pushNamed(context, AppRoutes.profile)),
        _buildMoreOption(Icons.school_outlined, 'Teachers', () =>
            Navigator.pushNamed(context, AppRoutes.teacherList)),
        _buildMoreOption(Icons.event_outlined, 'Events', () =>
            Navigator.pushNamed(context, AppRoutes.eventList)),
        _buildMoreOption(Icons.campaign_outlined, 'Announcements', () =>
            Navigator.pushNamed(context, AppRoutes.announcementList)),
        _buildMoreOption(Icons.settings_outlined, 'Settings', () =>
            Navigator.pushNamed(context, AppRoutes.settings)),
      ],
    );
  }

  Widget _buildMoreOption(IconData icon, String title, VoidCallback onTap) {
    return CustomCard(
      margin: const EdgeInsets.only(bottom: 8),
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(title, style: AppTextStyles.bodyBold),
          ),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 16,
            color: AppColors.textHint,
          ),
        ],
      ),
    );
  }

  // ───────────────────────── BOTTOM NAVIGATION ─────────────────────────

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textHint,
        selectedLabelStyle: GoogleFonts.poppins(
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.poppins(
          fontSize: 11,
          fontWeight: FontWeight.w400,
        ),
        elevation: 0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline_rounded),
            activeIcon: Icon(Icons.people_rounded),
            label: 'Students',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fact_check_outlined),
            activeIcon: Icon(Icons.fact_check_rounded),
            label: 'Attendance',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz_rounded),
            activeIcon: Icon(Icons.more_horiz_rounded),
            label: 'More',
          ),
        ],
      ),
    );
  }
}

// ───────────────────────── HELPER CLASS ─────────────────────────

class _QuickAction {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });
}
