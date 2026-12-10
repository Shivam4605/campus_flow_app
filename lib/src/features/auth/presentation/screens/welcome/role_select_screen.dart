import 'dart:developer';

import 'package:compus_flow_app/src/app/routes/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/utils/widgets/pop_button.dart';
import '../../riverpod_providers/welcome.controller/role_select_provider.dart';
import 'models/role_select_model.dart';

class RoleSelectScreen extends StatelessWidget {
  const RoleSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: _RoleSelectAppBar(),
      ),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20),
            Text(
              "Who Are You?",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 12),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.0),
              child: Text(
                "Please tell us a little bit more about yourself and who you are.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: Colors.grey, height: 1.4),
              ),
            ),
            SizedBox(height: 40),
            Expanded(child: _OptimizedRoleGrid()),
          ],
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
      backgroundColor: Colors.white,
      elevation: 0,
      leading: const PopButton(),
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
      duration: const Duration(milliseconds: 1000),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 300), () {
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

    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: GridView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: roles.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.85,
              ),
              itemBuilder: (context, index) {
                final role = roles[index];
                final String roleId = role.id;

                final double start = (index * 0.1).clamp(0.0, 0.5);
                final double end = (start + 0.6).clamp(0.0, 1.0);

                final Animation<double> scaleAnimation =
                    Tween<double>(begin: 0.0, end: 1.0).animate(
                      CurvedAnimation(
                        parent: animationController,
                        curve: Interval(start, end, curve: Curves.elasticOut),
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
                    child: BuildRoleCard(
                      id: roleId,
                      title: role.title,
                      subtitle: role.subtitle,
                      iconAsset: role.iconAsset,
                      isSelected: selectedRole == roleId,
                      onTap: () => ref
                          .read(roleSelectProvider.notifier)
                          .updateRole(roleId),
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
          child: SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () {
                final finalRole = ref.read(roleSelectProvider);
                log("Selected Role Profile: $finalRole");

                context.pushNamed(RouteName.loginScreenName);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 9, 48, 113),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
                elevation: 0,
              ),
              child: const Text(
                "Continue",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ],
    );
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
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : const Color(0xFFFBFBFD),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? const Color.fromARGB(255, 9, 48, 113)
                : Colors.transparent,
            width: 2,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.blue.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Image.asset(
                iconAsset,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Icon(
                  Icons.account_circle,
                  size: 60,
                  color: Colors.grey.shade400,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}
