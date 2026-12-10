import 'dart:developer';

import 'package:compus_flow_app/src/app/routes/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/utils/widgets/pop_button.dart';
import '../../riverpod_providers/welcome.controller/role_select_provider.dart';
import 'models/role_select_model.dart';

class RoleSelectScreen extends StatelessWidget {
  const RoleSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBodyBehindAppBar: true,
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: _RoleSelectAppBar(),
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.pageGradient),
        child: const SafeArea(
          child: Column(
            children: [
              SizedBox(height: kToolbarHeight - 24),
              _Header(),
              SizedBox(height: 28),
              Expanded(child: _OptimizedRoleGrid()),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleSelectAppBar extends StatelessWidget {
  const _RoleSelectAppBar();

  @override
  Widget build(BuildContext context) {
    return AppBar(
      forceMaterialTransparency: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: const PopButton(),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeOutCubic,
      builder: (context, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(
          offset: Offset(0, (1 - v) * 18),
          child: child,
        ),
      ),
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          children: [
            Text(
              'Who Are You?',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
                letterSpacing: -0.3,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Pick your role so we can set up the right\ncampus experience for you.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                height: 1.45,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptimizedRoleGrid extends ConsumerStatefulWidget {
  const _OptimizedRoleGrid();

  @override
  ConsumerState<_OptimizedRoleGrid> createState() => _OptimizedRoleGridState();
}

class _OptimizedRoleGridState extends ConsumerState<_OptimizedRoleGrid>
    with SingleTickerProviderStateMixin {
  final List<RoleSelectModel> roles = [
    RoleSelectModel(
      id: 'student',
      title: 'Student',
      subtitle: 'You are planning to use our platform for learning',
      iconAsset: 'assets/student_avatar.png',
    ),
    RoleSelectModel(
      id: 'Faculty',
      title: 'Faculty',
      subtitle: 'You are planning to use our platform for teaching',
      iconAsset: '',
    ),
    RoleSelectModel(
      id: 'Technician',
      title: 'Technician',
      subtitle: 'Create a world of learning with stories rooted',
      iconAsset: '',
    ),
    RoleSelectModel(
      id: 'Department Head',
      title: 'Department Head',
      subtitle: 'Create a world of learning with stories rooted',
      iconAsset: '',
    ),
    RoleSelectModel(
      id: 'Admin',
      title: 'Admin',
      subtitle: 'Create a world of learning with stories rooted',
      iconAsset: '',
    ),
  ];

  late AnimationController animationController;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 250), () {
        if (mounted) {
          animationController.forward();
        }
      });
    });
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedRole = ref.watch(roleSelectProvider);

    String? selectedTitle;
    for (final r in roles) {
      if (r.id == selectedRole) selectedTitle = r.title;
    }

    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: GridView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(bottom: 12),
              itemCount: roles.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.82,
              ),
              itemBuilder: (context, index) {
                final role = roles[index];
                final String roleId = role.id;

                final double start = (index * 0.1).clamp(0.0, 0.5);
                final double end = (start + 0.6).clamp(0.0, 1.0);

                final Animation<double> scaleAnimation =
                    Tween<double>(begin: 0.6, end: 1.0).animate(
                      CurvedAnimation(
                        parent: animationController,
                        curve: Interval(start, end, curve: Curves.easeOutBack),
                      ),
                    );

                final Animation<double> fadeAnimation =
                    Tween<double>(begin: 0.0, end: 1.0).animate(
                      CurvedAnimation(
                        parent: animationController,
                        curve: Interval(start, end, curve: Curves.easeIn),
                      ),
                    );

                return ScaleTransition(
                  scale: scaleAnimation,
                  child: FadeTransition(
                    opacity: fadeAnimation,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: BuildRoleCard(
                        id: roleId,
                        title: role.title,
                        subtitle: role.subtitle,
                        iconAsset: role.iconAsset,
                        isSelected: selectedRole == roleId,
                        onTap: () {
                          HapticFeedback.selectionClick();
                          ref
                              .read(roleSelectProvider.notifier)
                              .updateRole(roleId);
                        },
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            left: 24,
            right: 24,
            bottom: 24,
            top: 10,
          ),
          child: _ContinueButton(
            label: selectedTitle == null
                ? 'Continue'
                : 'Continue as $selectedTitle',
            onTap: () {
              final finalRole = ref.read(roleSelectProvider);
              log("Selected Role Profile: $finalRole");
              context.pushNamed(RouteName.loginScreenName);
            },
          ),
        ),
      ],
    );
  }
}

class _ContinueButton extends StatefulWidget {
  const _ContinueButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<_ContinueButton> createState() => _ContinueButtonState();
}

class _ContinueButtonState extends State<_ContinueButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _pressed ? 0.97 : 1.0,
      duration: const Duration(milliseconds: 120),
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: AppColors.primaryGradient,
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadowStrong,
              blurRadius: 18,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(28),
            onTap: widget.onTap,
            onHighlightChanged: (v) {
              if (_pressed != v) setState(() => _pressed = v);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Text(
                    widget.label,
                    key: ValueKey(widget.label),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textOnPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.arrow_forward_rounded,
                  color: AppColors.textOnPrimary,
                  size: 22,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RoleStyle {
  const _RoleStyle(this.icon, this.color);
  final IconData icon;
  final Color color;
}

_RoleStyle _styleFor(String id) {
  switch (id) {
    case 'student':
      return const _RoleStyle(Icons.school_rounded, AppColors.accent);
    case 'Faculty':
      return const _RoleStyle(Icons.menu_book_rounded, AppColors.secondary);
    case 'Technician':
      return const _RoleStyle(Icons.build_rounded, AppColors.warning);
    case 'Department Head':
      return const _RoleStyle(Icons.apartment_rounded, AppColors.success);
    case 'Admin':
      return const _RoleStyle(
        Icons.admin_panel_settings_rounded,
        AppColors.pink,
      );
    default:
      return const _RoleStyle(Icons.account_circle_rounded, AppColors.accent);
  }
}

class BuildRoleCard extends StatelessWidget {
  final String id;
  final String title;
  final String subtitle;
  final String iconAsset;
  final bool isSelected;
  final VoidCallback onTap;

  const BuildRoleCard({
    super.key,
    required this.id,
    required this.title,
    required this.subtitle,
    required this.iconAsset,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final style = _styleFor(id);

    return AnimatedScale(
      scale: isSelected ? 1.03 : 1.0,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOutBack,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(24),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  padding: const EdgeInsets.fromLTRB(14, 18, 14, 14),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.border,
                      width: isSelected ? 2 : 1.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: isSelected
                            ? AppColors.shadowSoft
                            : const Color.fromRGBO(9, 48, 113, 0.05),
                        blurRadius: isSelected ? 22 : 10,
                        offset: Offset(0, isSelected ? 10 : 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Center(
                          child: _RoleBadge(
                            style: style,
                            iconAsset: iconAsset,
                            isSelected: isSelected,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          height: 1.3,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Check mark badge
          Positioned(
            top: -6,
            right: -6,
            child: AnimatedScale(
              scale: isSelected ? 1 : 0,
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutBack,
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.surface, width: 2.5),
                ),
                child: const Icon(
                  Icons.check_rounded,
                  size: 16,
                  color: AppColors.textOnPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoleBadge extends StatelessWidget {
  const _RoleBadge({
    required this.style,
    required this.iconAsset,
    required this.isSelected,
  });

  final _RoleStyle style;
  final String iconAsset;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final fallback = Icon(style.icon, size: 36, color: style.color);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: 76,
      height: 76,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: style.color.withValues(alpha: isSelected ? 0.20 : 0.12),
      ),
      child: Center(
        child: iconAsset.isEmpty
            ? fallback
            : Padding(
                padding: const EdgeInsets.all(8),
                child: Image.asset(
                  iconAsset,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => fallback,
                ),
              ),
      ),
    );
  }
}
