import 'package:compus_flow_app/src/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

import '../student_profile_screen/student_profile_screen.dart';
import 'student_home_screen.dart';

class StudentBottomNav extends StatefulWidget {
  const StudentBottomNav({super.key});

  @override
  State<StudentBottomNav> createState() => _StudentBottomNavState();
}

class _StudentBottomNavState extends State<StudentBottomNav> {
  ValueNotifier<int> tabs = ValueNotifier<int>(0);

  final List<Widget> _navList = [
    const StudentHomeScreen(),
    const AnalyaticsScreen(),
    const ProfileScreen(),
    const StudentProfileScreen(),
  ];

  final List<IconData> items = [
    Icons.home_rounded,
    Icons.explore_rounded,
    Icons.bar_chart_rounded,
    Icons.person_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ValueListenableBuilder<int>(
        valueListenable: tabs,
        builder: (context, currentIndex, child) {
          return IndexedStack(
            key: ValueKey<int>(currentIndex),
            index: tabs.value,
            children: _navList,
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(20, 0, 20, 14),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: AppColors.divider),
            boxShadow: const [
              BoxShadow(
                color: AppColors.shadowSoft,
                blurRadius: 30,
                offset: Offset(0, 12),
              ),
            ],
          ),

          child: ValueListenableBuilder<int>(
            valueListenable: tabs,
            builder: (context, currentIndex, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(items.length, (index) {
                  final on = tabs.value == index;
                  return GestureDetector(
                    onTap: () => tabs.value = index,
                    behavior: HitTestBehavior.opaque,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOutCubic,
                      padding: EdgeInsets.symmetric(
                        horizontal: on ? 22 : 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        gradient: on ? AppColors.primaryGradient : null,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        items[index],
                        color: on
                            ? AppColors.textOnPrimary
                            : AppColors.navInactive,
                      ),
                    ),
                  );
                }),
              );
            },
          ),
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [const Text('profile Screen')],
        ),
      ),
    );
  }
}

class AnalyaticsScreen extends StatelessWidget {
  const AnalyaticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Analyatics Screen')));
  }
}

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('About Us Screen')));
  }
}
