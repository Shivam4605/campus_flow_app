import 'package:compus_flow_app/src/core/constants/app_colors.dart';

import '../notices_screen/notices_management_screen.dart';
import '../events_management_screen/event_screen.dart';

import 'package:flutter/material.dart';

import 'package:compus_flow_app/src/features/faculty/presentation/screens/faculty_profile_screen/faculty_profile_screen.dart';

import 'package:compus_flow_app/src/features/faculty/presentation/screens/faculty_home_screen/faculty_home_screen.dart';

class FacultyBottomNav extends StatefulWidget {
  const FacultyBottomNav({super.key});

  @override
  State<FacultyBottomNav> createState() => _FacultyBottomNavState();
}

class _FacultyBottomNavState extends State<FacultyBottomNav> {
  ValueNotifier<int> tabs = ValueNotifier<int>(0);

  final List<Widget> _navList = [
    const FacultyHomeScreen(),
    const NoticesScreen(),
    const EventsScreen(),
    const FacultyProfileScreen(),
  ];

  final List<IconData> items = [
    Icons.home_rounded,
    Icons.campaign_rounded,
    Icons.event_rounded,
    Icons.person_rounded,
  ];

  @override
  void dispose() {
    tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ValueListenableBuilder<int>(
        valueListenable: tabs,
        builder: (context, currentIndex, child) {
          return IndexedStack(index: tabs.value, children: _navList);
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
