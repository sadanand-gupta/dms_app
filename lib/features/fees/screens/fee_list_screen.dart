import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/stat_card.dart';
import '../../../core/widgets/search_bar_widget.dart';
import '../../../core/widgets/profile_avatar.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../data/models/fee_model.dart';
import '../../../data/hardcoded/mock_data.dart';

class FeeListScreen extends StatefulWidget {
  const FeeListScreen({super.key});

  @override
  State<FeeListScreen> createState() => _FeeListScreenState();
}

class _FeeListScreenState extends State<FeeListScreen> {
  final _currencyFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '\u20B9',
    decimalDigits: 0,
  );

  String _selectedFilter = 'All';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  final List<String> _filterTabs = [
    'All',
    'Paid',
    'Pending',
    'Overdue',
    'Partial',
  ];

  List<FeeModel> get _allFees => MockData.feeRecords;

  List<FeeModel> get _filteredFees {
    List<FeeModel> fees = _allFees;

    // Apply status filter
    if (_selectedFilter != 'All') {
      fees = fees.where((f) => f.status == _selectedFilter).toList();
    }

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      fees = fees
          .where((f) =>
              f.studentName.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    return fees;
  }

  double get _totalCollected => _allFees
      .where((f) => f.status == 'Paid')
      .fold(0.0, (sum, f) => sum + f.totalPayable);

  double get _totalPending => _allFees
      .where((f) => f.status == 'Pending' || f.status == 'Partial')
      .fold(0.0, (sum, f) => sum + f.totalPayable);

  double get _totalOverdue => _allFees
      .where((f) => f.status == 'Overdue')
      .fold(0.0, (sum, f) => sum + f.totalPayable);

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const CustomAppBar(
        title: 'Fee Management',
        showBackButton: true,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.collectFee);
        },
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: Text(
          'Collect Fee',
          style: AppTextStyles.button,
        ),
      ),
      body: Column(
        children: [
          // Summary stat cards
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: StatCard(
                    icon: Icons.check_circle_outline_rounded,
                    title: 'Total Collected',
                    value: _currencyFormat.format(_totalCollected),
                    color: AppColors.success,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatCard(
                    icon: Icons.schedule_rounded,
                    title: 'Total Pending',
                    value: _currencyFormat.format(_totalPending),
                    color: AppColors.warning,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatCard(
                    icon: Icons.warning_amber_rounded,
                    title: 'Overdue',
                    value: _currencyFormat.format(_totalOverdue),
                    color: AppColors.error,
                  ),
                ),
              ],
            ),
          ),

          // Filter chips
          _buildFilterChips(),

          // Search bar
          SearchBarWidget(
            hintText: 'Search by student name...',
            controller: _searchController,
            showFilter: false,
            onChanged: (query) {
              setState(() {
                _searchQuery = query;
              });
            },
          ),

          // Fee records list
          Expanded(
            child: _filteredFees.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 80),
                    itemCount: _filteredFees.length,
                    itemBuilder: (context, index) {
                      return _buildFeeRecordTile(_filteredFees[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: _filterTabs.map((tab) {
          final isSelected = _selectedFilter == tab;
          final count = tab == 'All'
              ? _allFees.length
              : _allFees.where((f) => f.status == tab).length;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              selected: isSelected,
              label: Text('$tab ($count)'),
              labelStyle: AppTextStyles.caption.copyWith(
                color: isSelected ? Colors.white : AppColors.textPrimary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
              backgroundColor: AppColors.surface,
              selectedColor: _getFilterColor(tab),
              side: BorderSide(
                color: isSelected
                    ? _getFilterColor(tab)
                    : AppColors.border,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              showCheckmark: false,
              onSelected: (_) {
                setState(() {
                  _selectedFilter = tab;
                });
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Color _getFilterColor(String status) {
    switch (status) {
      case 'Paid':
        return AppColors.paid;
      case 'Pending':
        return AppColors.pending;
      case 'Overdue':
        return AppColors.overdue;
      case 'Partial':
        return AppColors.partial;
      default:
        return AppColors.primary;
    }
  }

  Widget _buildFeeRecordTile(FeeModel fee) {
    final dateFormat = DateFormat('dd MMM yyyy');
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            Navigator.pushNamed(
              context,
              AppRoutes.feeDetail,
              arguments: fee,
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                // Student avatar
                ProfileAvatar(
                  imageUrl: '',
                  name: fee.studentName,
                  radius: 22,
                ),
                const SizedBox(width: 12),

                // Fee info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              fee.studentName,
                              style: AppTextStyles.bodyBold,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          StatusBadge.fee(fee.status),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        fee.feeType,
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              _currencyFormat.format(fee.totalPayable),
                              style: AppTextStyles.bodyBold.copyWith(
                                color: AppColors.primary,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Icon(
                            Icons.calendar_today_rounded,
                            size: 12,
                            color: AppColors.textHint,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            dateFormat.format(fee.dueDate),
                            style: AppTextStyles.overline.copyWith(
                              color: AppColors.textHint,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 4),
                Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.textHint,
                  size: 22,
                ),
              ],
            ),
          ),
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
            Icons.receipt_long_rounded,
            size: 64,
            color: AppColors.textHint.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'No fee records found',
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.textHint,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try changing the filter or search term',
            style: AppTextStyles.caption,
          ),
        ],
      ),
    );
  }
}
