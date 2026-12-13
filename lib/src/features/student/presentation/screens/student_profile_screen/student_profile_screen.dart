import 'dart:developer';

import 'package:compus_flow_app/src/core/dependencies_injection_container/dependency_injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../app/routes/route_name.dart';
import '../../../../../core/constants/app_colors.dart';

class StudentProfileScreen extends StatelessWidget {
  const StudentProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: DecoratedBox(
        decoration: const BoxDecoration(gradient: AppColors.pageGradient),
        child: ListView(
          padding: const EdgeInsets.only(bottom: 40),
          children: const [
            _FadeIn(0, ProfileHeader()),
            SizedBox(height: 28),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _FadeIn(
                    1,
                    ProfileInfoCard(
                      title: 'Personal information',
                      icon: Icons.person_rounded,
                      color: AppColors.accent,
                      bg: AppColors.accentSoft,
                      rows: [
                        InfoRow(
                          Icons.mail_rounded,
                          'Email',
                          'alex.morgan@college.edu',
                        ),
                        InfoRow(
                          Icons.phone_rounded,
                          'Phone',
                          '+91 98765 43210',
                        ),
                        InfoRow(
                          Icons.cake_rounded,
                          'Date of birth',
                          '14 Aug 2004',
                        ),
                        InfoRow(Icons.bloodtype_rounded, 'Blood group', 'B+'),
                        InfoRow(
                          Icons.home_rounded,
                          'Address',
                          'Pune, Maharashtra',
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 18),
                  _FadeIn(
                    2,
                    ProfileInfoCard(
                      title: 'Academic details',
                      icon: Icons.school_rounded,
                      color: AppColors.secondary,
                      bg: AppColors.secondarySoft,
                      rows: [
                        InfoRow(
                          Icons.badge_rounded,
                          'Roll number',
                          'CSE2023-045',
                        ),
                        InfoRow(
                          Icons.account_tree_rounded,
                          'Department',
                          'Computer Science',
                        ),
                        InfoRow(
                          Icons.calendar_today_rounded,
                          'Batch',
                          '2023 - 2027',
                        ),
                        InfoRow(Icons.layers_rounded, 'Division', 'Section B'),
                        InfoRow(
                          Icons.supervisor_account_rounded,
                          'Class mentor',
                          'Prof. Sharma',
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 18),
                  _FadeIn(3, ProfileMenuSection()),
                  SizedBox(height: 22),
                  _FadeIn(4, LogoutButton()),
                  SizedBox(height: 14),
                  Center(
                    child: Text(
                      'Version 1.0.0',
                      style: TextStyle(color: AppColors.textHint, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 44),
    child: Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.only(bottom: 70),
          decoration: const BoxDecoration(
            gradient: AppColors.cardGradient,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowStrong,
                blurRadius: 28,
                offset: Offset(0, 14),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                right: -50,
                top: -40,
                child: Container(
                  width: 190,
                  height: 190,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.onPrimaryFaint,
                  ),
                ),
              ),
              Positioned(
                left: -40,
                bottom: -30,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.onPrimaryFaint,
                  ),
                ),
              ),
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          // _HeaderButton(
                          //   Icons.arrow_back_ios_new_rounded,
                          //   () => Navigator.maybePop(context),
                          // ),
                          const Expanded(
                            child: Text(
                              'My Profile',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.textOnPrimary,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          _HeaderButton(Icons.edit_rounded, () {}),
                        ],
                      ),
                      const SizedBox(height: 18),
                      const ProfileAvatar(),
                      const SizedBox(height: 14),
                      const Text(
                        'Alex Morgan',
                        style: TextStyle(
                          color: AppColors.textOnPrimary,
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Enrollment ID • 2023CSE045',
                        style: TextStyle(
                          color: AppColors.onPrimaryMuted,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _HeaderChip(Icons.school_rounded, 'B.Tech CSE'),
                          SizedBox(width: 8),
                          _HeaderChip(Icons.layers_rounded, 'Semester 5'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const Positioned(
          left: 20,
          right: 20,
          bottom: -44,
          child: ProfileStatsRow(),
        ),
      ],
    ),
  );
}

class _HeaderButton extends StatelessWidget {
  const _HeaderButton(this.icon, this.onTap);
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: AppColors.onPrimaryFaint,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, size: 18, color: AppColors.textOnPrimary),
    ),
  );
}

class _HeaderChip extends StatelessWidget {
  const _HeaderChip(this.icon, this.label);
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: AppColors.onPrimaryFaint,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.highlight),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textOnPrimary,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key});

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Container(
        padding: const EdgeInsets.all(4),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [AppColors.highlight, AppColors.secondary, AppColors.pink],
          ),
        ),
        child: const CircleAvatar(
          radius: 48,
          backgroundColor: AppColors.surface,
          child: Text(
            'A',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 40,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
      Positioned(
        right: 2,
        bottom: 2,
        child: Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            gradient: AppColors.accentGradient,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.surface, width: 2.5),
          ),
          child: const Icon(
            Icons.camera_alt_rounded,
            size: 15,
            color: AppColors.textOnPrimary,
          ),
        ),
      ),
    ],
  );
}

class ProfileStatsRow extends StatelessWidget {
  const ProfileStatsRow({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 16),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: AppColors.divider),
      boxShadow: const [
        BoxShadow(
          color: AppColors.shadowSoft,
          blurRadius: 24,
          offset: Offset(0, 10),
        ),
      ],
    ),
    child: const Row(
      children: [
        _StatItem('72%', 'Attendance', AppColors.warning),
        _StatDivider(),
        _StatItem('8.4', 'CGPA', AppColors.success),
        _StatDivider(),
        _StatItem('3', 'Pending', AppColors.accent),
      ],
    ),
  );
}

class _StatItem extends StatelessWidget {
  const _StatItem(this.value, this.label, this.color);
  final String value, label;
  final Color color;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(color: AppColors.textHint, fontSize: 12),
        ),
      ],
    ),
  );
}

class _StatDivider extends StatelessWidget {
  const _StatDivider();

  @override
  Widget build(BuildContext context) =>
      Container(width: 1, height: 32, color: AppColors.divider);
}

class ProfileInfoCard extends StatelessWidget {
  const ProfileInfoCard({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.bg,
    required this.rows,
  });
  final String title;
  final IconData icon;
  final Color color, bg;
  final List<InfoRow> rows;

  @override
  Widget build(BuildContext context) => _Card(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
    child: Column(
      children: [
        Row(
          children: [
            _IconTile(icon, color, bg, size: 38),
            const SizedBox(width: 10),
            Text(
              title,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        for (int i = 0; i < rows.length; i++) ...[
          rows[i],
          if (i != rows.length - 1)
            const Divider(height: 1, color: AppColors.divider),
        ],
      ],
    ),
  );
}

class InfoRow extends StatelessWidget {
  const InfoRow(this.icon, this.label, this.value, {super.key});
  final IconData icon;
  final String label, value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 13),
    child: Row(
      children: [
        Icon(icon, size: 18, color: AppColors.textHint),
        const SizedBox(width: 12),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 13.5,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    ),
  );
}

class ProfileMenuSection extends StatelessWidget {
  const ProfileMenuSection({super.key});

  @override
  Widget build(BuildContext context) => const _Card(
    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
    child: Column(
      children: [
        NotificationToggleTile(),
        ProfileMenuTile(
          Icons.lock_rounded,
          'Change password',
          AppColors.warning,
          AppColors.warningSoft,
        ),
        ProfileMenuTile(
          Icons.report_problem_rounded,
          'My complaints',
          AppColors.error,
          AppColors.errorSoft,
        ),
        ProfileMenuTile(
          Icons.shield_rounded,
          'Privacy & security',
          AppColors.success,
          AppColors.successSoft,
        ),
        ProfileMenuTile(
          Icons.help_rounded,
          'Help & support',
          AppColors.highlight,
          AppColors.highlightSoft,
        ),
        ProfileMenuTile(
          Icons.info_rounded,
          'About app',
          AppColors.pink,
          AppColors.pinkSoft,
        ),
      ],
    ),
  );
}

class ProfileMenuTile extends StatelessWidget {
  const ProfileMenuTile(
    this.icon,
    this.title,
    this.color,
    this.bg, {
    super.key,
  });
  final IconData icon;
  final String title;
  final Color color, bg;

  @override
  Widget build(BuildContext context) => ListTile(
    onTap: () {},
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    leading: _IconTile(icon, color, bg, size: 40),
    title: Text(
      title,
      style: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 14.5,
        fontWeight: FontWeight.w700,
      ),
    ),
    trailing: const Icon(
      Icons.chevron_right_rounded,
      color: AppColors.textHint,
    ),
  );
}

class NotificationToggleTile extends StatefulWidget {
  const NotificationToggleTile({super.key});

  @override
  State<NotificationToggleTile> createState() => _NotificationToggleTileState();
}

class _NotificationToggleTileState extends State<NotificationToggleTile> {
  ValueNotifier<bool> enable = ValueNotifier<bool>(false);

  @override
  Widget build(BuildContext context) {
    log('NotificationToggleTile build');

    return ListTile(
      leading: const _IconTile(
        Icons.notifications_rounded,
        AppColors.accent,
        AppColors.accentSoft,
        size: 40,
      ),
      title: const Text(
        'Notifications',
        style: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 14.5,
          fontWeight: FontWeight.w700,
        ),
      ),
      trailing: ValueListenableBuilder<bool>(
        valueListenable: enable,
        builder: (context, value, child) {
          return Switch(
            value: value,
            // ignore: deprecated_member_use
            activeColor: AppColors.textOnPrimary,
            activeTrackColor: AppColors.accent,
            inactiveTrackColor: AppColors.divider,
            inactiveThumbColor: AppColors.surface,
            trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
            onChanged: (v) {
              enable.value = v;
            },
          );
        },
      ),
    );
  }
}

class LogoutButton extends ConsumerWidget {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logoutProvider = ref.watch(firebaseAuthProvider);

    return Material(
      color: AppColors.errorSoft,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () async {
          final SharedPreferences sharedPreferences =
              await SharedPreferences.getInstance();

          await logoutProvider.signOut();

          await sharedPreferences.clear();

          if (!context.mounted) return;

          context.goNamed(RouteName.onboardingScreenName);
        },
        child: const SizedBox(
          height: 56,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.logout_rounded, color: AppColors.error),
              SizedBox(width: 10),
              Text(
                'Log out',
                style: TextStyle(
                  color: AppColors.error,
                  fontSize: 15.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child, this.padding = const EdgeInsets.all(16)});
  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: padding,
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: AppColors.divider),
      boxShadow: const [
        BoxShadow(
          color: AppColors.cardShadow,
          blurRadius: 18,
          offset: Offset(0, 8),
        ),
      ],
    ),
    child: child,
  );
}

class _IconTile extends StatelessWidget {
  const _IconTile(this.icon, this.color, this.bg, {this.size = 46});
  final IconData icon;
  final Color color, bg;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(size * 0.3),
    ),
    child: Icon(icon, color: color, size: size * 0.5),
  );
}

class _FadeIn extends StatelessWidget {
  const _FadeIn(this.index, this.child);
  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: Duration(milliseconds: 300 + index * 90),
    curve: Curves.easeOutCubic,
    builder: (_, v, c) => Opacity(
      opacity: v,
      child: Transform.translate(offset: Offset(0, 24 * (1 - v)), child: c),
    ),
    child: child,
  );
}
