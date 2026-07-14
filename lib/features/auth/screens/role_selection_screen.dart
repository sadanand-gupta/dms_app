import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_images.dart';
import '../../../core/widgets/profile_avatar.dart';
import '../../../core/routes/app_routes.dart';

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen>
    with TickerProviderStateMixin {
  late final AnimationController _staggerController;
  late final List<Animation<double>> _cardFadeAnimations;
  late final List<Animation<Offset>> _cardSlideAnimations;

  final List<_RoleItem> _roles = [
    _RoleItem(
      title: 'Admin',
      description: 'Manage everything',
      icon: Icons.admin_panel_settings,
      color: AppColors.primary,
      gradient: AppColors.primaryGradient,
      route: AppRoutes.adminDashboard,
    ),
    _RoleItem(
      title: 'Teacher',
      description: 'Classes & students',
      icon: Icons.school,
      color: AppColors.secondary,
      gradient: AppColors.secondaryGradient,
      route: AppRoutes.teacherDashboard,
    ),
    _RoleItem(
      title: 'Student',
      description: 'My academics',
      icon: Icons.person,
      color: AppColors.accent,
      gradient: AppColors.accentGradient,
      route: AppRoutes.studentDashboard,
    ),
    _RoleItem(
      title: 'Parent',
      description: "Track child's progress",
      icon: Icons.family_restroom,
      color: Colors.purple,
      gradient: const LinearGradient(
        colors: [Colors.purple, Color(0xFFBA68C8)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      route: AppRoutes.parentDashboard,
    ),
  ];

  @override
  void initState() {
    super.initState();

    _staggerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _cardFadeAnimations = List.generate(4, (index) {
      final start = 0.15 * index;
      final end = start + 0.4;
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _staggerController,
          curve: Interval(start, end.clamp(0.0, 1.0), curve: Curves.easeOut),
        ),
      );
    });

    _cardSlideAnimations = List.generate(4, (index) {
      final start = 0.15 * index;
      final end = start + 0.4;
      return Tween<Offset>(
        begin: const Offset(0, 0.3),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _staggerController,
          curve:
              Interval(start, end.clamp(0.0, 1.0), curve: Curves.easeOutCubic),
        ),
      );
    });

    _staggerController.forward();
  }

  @override
  void dispose() {
    _staggerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Select Role',
          style: AppTextStyles.heading3.copyWith(color: Colors.white),
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Logout',
            onPressed: () {
              Navigator.pushReplacementNamed(context, AppRoutes.login);
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Gradient header with profile info
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
              child: Column(
                children: [
                  ProfileAvatar(
                    imageUrl: AppImages.teacher1,
                    name: 'Dr. Rajesh Kumar',
                    radius: 40,
                    borderColor: Colors.white,
                    borderWidth: 3,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Welcome, Dr. Rajesh Kumar',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Choose your role to continue',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Role cards grid
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.92,
                  ),
                  itemCount: _roles.length,
                  itemBuilder: (context, index) {
                    return SlideTransition(
                      position: _cardSlideAnimations[index],
                      child: FadeTransition(
                        opacity: _cardFadeAnimations[index],
                        child: _RoleCard(
                          role: _roles[index],
                          onTap: () {
                            Navigator.pushReplacementNamed(
                              context,
                              _roles[index].route,
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // Footer
            Padding(
              padding: const EdgeInsets.only(bottom: 24, top: 8),
              child: Text(
                'You can switch roles anytime from settings',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textHint,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoleItem {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final Gradient gradient;
  final String route;

  const _RoleItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.gradient,
    required this.route,
  });
}

class _RoleCard extends StatefulWidget {
  final _RoleItem role;
  final VoidCallback onTap;

  const _RoleCard({
    required this.role,
    required this.onTap,
  });

  @override
  State<_RoleCard> createState() => _RoleCardState();
}

class _RoleCardState extends State<_RoleCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _tapController;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _tapController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _tapController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _tapController.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    _tapController.forward();
  }

  void _onTapUp(TapUpDetails details) {
    _tapController.reverse();
  }

  void _onTapCancel() {
    _tapController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        onTap: () {
          _tapController.forward().then((_) {
            _tapController.reverse().then((_) {
              widget.onTap();
            });
          });
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: widget.role.color.withValues(alpha: 0.15),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon in colored circle
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  gradient: widget.role.gradient,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: widget.role.color.withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(
                  widget.role.icon,
                  color: Colors.white,
                  size: 30,
                ),
              ),

              const SizedBox(height: 14),

              // Role name
              Text(
                widget.role.title,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 4),

              // Description
              Text(
                widget.role.description,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 10),

              // Arrow indicator
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: widget.role.color.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_forward_rounded,
                  color: widget.role.color,
                  size: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
