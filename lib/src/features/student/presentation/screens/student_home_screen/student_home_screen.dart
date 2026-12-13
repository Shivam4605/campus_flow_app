import 'dart:math' as math;

import 'package:compus_flow_app/src/app/routes/route_name.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_colors.dart';

class StudentHomeScreen extends StatelessWidget {
  const StudentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true,
      body: HomeBackground(
        child: SafeArea(
          child: ListView(
            physics: BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
            children: [
              const FadeIn(0, HomeHeader()),
              const SizedBox(height: 18),
              const FadeIn(1, HomeSearchBar()),
              const SizedBox(height: 20),
              const FadeIn(2, AttendanceHeroCard()),
              const SizedBox(height: 14),
              const FadeIn(3, NextLectureCard()),
              const SizedBox(height: 26),
              FadeIn(4, QuickServices(context: context)),
              const SizedBox(height: 26),
              const FadeIn(5, NoticeBoard()),
              const SizedBox(height: 26),
              const FadeIn(6, TodayTimetable()),
              const SizedBox(height: 26),
              const FadeIn(7, AssignmentsSection()),
              const SizedBox(height: 26),
              const FadeIn(8, ComplaintTrackerCard()),
              const SizedBox(height: 26),
              const FadeIn(9, EventsSection()),
            ],
          ),
        ),
      ),
    );
  }
}

class FadeIn extends StatelessWidget {
  const FadeIn(this.index, this.child, {super.key});
  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: Duration(milliseconds: 450 + index * 80),
    curve: Curves.easeOutCubic,
    builder: (_, v, c) => Opacity(
      opacity: v,
      child: Transform.translate(offset: Offset(0, 24 * (1 - v)), child: c),
    ),
    child: child,
  );
}

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
    this.color = AppColors.surface,
  });
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: color,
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
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    ),
  );
}

class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.action});
  final String title;
  final String? action;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
        const Spacer(),
        if (action != null)
          Text(
            action!,
            style: const TextStyle(
              color: AppColors.accent,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
      ],
    ),
  );
}

class StatusChip extends StatelessWidget {
  const StatusChip(this.label, this.color, this.bg, {super.key});
  final String label;
  final Color color, bg;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      label,
      style: TextStyle(
        color: color,
        fontSize: 11.5,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

class IconTile extends StatelessWidget {
  const IconTile(this.icon, this.color, this.bg, {super.key, this.size = 46});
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

class HomeBackground extends StatelessWidget {
  const HomeBackground({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      const DecoratedBox(
        decoration: BoxDecoration(gradient: AppColors.pageGradient),
        child: SizedBox.expand(),
      ),
      const Positioned(
        top: -70,
        right: -60,
        child: _Orb(240, AppColors.orbPurple),
      ),
      const Positioned(
        top: 300,
        left: -90,
        child: _Orb(220, AppColors.orbCyan),
      ),
      const Positioned(
        bottom: 60,
        right: -80,
        child: _Orb(240, AppColors.orbPink),
      ),
      child,
    ],
  );
}

class _Orb extends StatelessWidget {
  const _Orb(this.size, this.color);
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: RadialGradient(colors: [color, Colors.transparent]),
    ),
  );
}

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        padding: const EdgeInsets.all(2.5),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: AppColors.accentGradient,
        ),
        child: const CircleAvatar(
          radius: 22,
          backgroundColor: AppColors.surface,
          child: Text(
            'A',
            style: TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w800,
              fontSize: 18,
            ),
          ),
        ),
      ),
      const SizedBox(width: 12),
      const Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good morning 👋',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
            SizedBox(height: 2),
            Text(
              'Alex Morgan',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              'B.Tech CSE • Sem 5',
              style: TextStyle(color: AppColors.textHint, fontSize: 12),
            ),
          ],
        ),
      ),
      const BellButton(),
    ],
  );
}

class BellButton extends StatelessWidget {
  const BellButton({super.key});

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: AppColors.glass,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.glassBorder),
          boxShadow: const [
            BoxShadow(
              color: AppColors.cardShadow,
              blurRadius: 16,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: const Icon(
          Icons.notifications_none_rounded,
          color: AppColors.primary,
        ),
      ),
      Positioned(
        top: 11,
        right: 12,
        child: Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: AppColors.pink,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.surface, width: 2),
          ),
        ),
      ),
    ],
  );
}

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) => Container(
    height: 54,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: AppColors.border),
      boxShadow: const [
        BoxShadow(
          color: AppColors.cardShadow,
          blurRadius: 20,
          offset: Offset(0, 8),
        ),
      ],
    ),
    child: Row(
      children: [
        const Icon(Icons.search_rounded, color: AppColors.textHint),
        const SizedBox(width: 10),
        const Expanded(
          child: Text(
            'Search subjects, notices, complaints…',
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: AppColors.textHint, fontSize: 14.5),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.accentSoft,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.tune_rounded,
            size: 18,
            color: AppColors.accent,
          ),
        ),
      ],
    ),
  );
}

class AttendanceHeroCard extends StatelessWidget {
  const AttendanceHeroCard({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      gradient: AppColors.cardGradient,
      borderRadius: BorderRadius.circular(28),
      boxShadow: const [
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
          right: -60,
          top: -70,
          child: Container(
            width: 160,
            height: 160,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.onPrimaryFaint,
            ),
          ),
        ),
        Column(
          children: [
            Row(
              children: [
                const AttendanceRing(percent: 0.72),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Overall Attendance',
                        style: TextStyle(
                          color: AppColors.onPrimaryMuted,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8),
                      _WarningPill(),
                      SizedBox(height: 8),
                      Text(
                        'Attend 6 more classes to reach 75%',
                        style: TextStyle(
                          color: AppColors.textOnPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const Row(
              children: [
                _Stat('36', 'Present'),
                _Stat('14', 'Absent'),
                _Stat('50', 'Total'),
              ],
            ),
          ],
        ),
      ],
    ),
  );
}

class _WarningPill extends StatelessWidget {
  const _WarningPill();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: AppColors.warning,
      borderRadius: BorderRadius.circular(20),
    ),
    child: const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.warning_amber_rounded,
          size: 14,
          color: AppColors.textOnPrimary,
        ),
        SizedBox(width: 4),
        Text(
          'Shortage warning',
          style: TextStyle(
            color: AppColors.textOnPrimary,
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}

class _Stat extends StatelessWidget {
  const _Stat(this.value, this.label);
  final String value, label;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.onPrimaryFaint,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: AppColors.textOnPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.onPrimaryMuted,
              fontSize: 11.5,
            ),
          ),
        ],
      ),
    ),
  );
}

class AttendanceRing extends StatelessWidget {
  const AttendanceRing({super.key, required this.percent});
  final double percent;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: percent),
    duration: const Duration(milliseconds: 1200),
    curve: Curves.easeOutCubic,
    builder: (_, v, _) => SizedBox(
      width: 110,
      height: 110,
      child: CustomPaint(
        painter: _RingPainter(v),
        child: Center(
          child: Text(
            '${(v * 100).round()}%',
            style: const TextStyle(
              color: AppColors.textOnPrimary,
              fontSize: 26,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    ),
  );
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.value);
  final double value;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 11.0;
    final rect = Offset.zero & size;
    final arc = rect.deflate(stroke / 2);
    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = AppColors.onPrimaryFaint;
    final fill = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..shader = const SweepGradient(
        startAngle: -math.pi / 2,
        endAngle: 3 * math.pi / 2,
        colors: [AppColors.highlight, AppColors.secondary, AppColors.pink],
      ).createShader(rect);
    canvas.drawArc(arc, 0, math.pi * 2, false, base);
    canvas.drawArc(arc, -math.pi / 2, math.pi * 2 * value, false, fill);
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.value != value;
}

class NextLectureCard extends StatelessWidget {
  const NextLectureCard({super.key});

  @override
  Widget build(BuildContext context) => AppCard(
    child: Row(
      children: [
        const IconTile(
          Icons.schedule_rounded,
          AppColors.secondary,
          AppColors.secondarySoft,
          size: 52,
        ),
        const SizedBox(width: 14),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'NEXT LECTURE',
                style: TextStyle(
                  color: AppColors.textHint,
                  fontSize: 11,
                  letterSpacing: 1,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Data Structures',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Room 204 • Prof. Sharma',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Column(
            children: [
              Text(
                '25',
                style: TextStyle(
                  color: AppColors.textOnPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                'min',
                style: TextStyle(color: AppColors.onPrimaryMuted, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class QuickServices extends StatelessWidget {
  const QuickServices({super.key, required this.context});

  final BuildContext context;

  static const _items = [
    ServiceItem(
      Icons.fact_check_rounded,
      'Attendance',
      AppColors.accent,
      AppColors.accentSoft,
      routeName: RouteName.complaintsScreenName,
    ),
    ServiceItem(
      Icons.calendar_month_rounded,
      'Timetable',
      AppColors.secondary,
      AppColors.secondarySoft,
      routeName: RouteName.complaintsScreenName,
    ),
    ServiceItem(
      Icons.report_problem_rounded,
      'Complaints',
      AppColors.error,
      AppColors.errorSoft,
      routeName: RouteName.complaintsScreenName,
    ),
    ServiceItem(
      Icons.assignment_rounded,
      'Assignments',
      AppColors.warning,
      AppColors.warningSoft,
      routeName: RouteName.complaintsScreenName,
    ),
    ServiceItem(
      Icons.campaign_rounded,
      'Notices',
      AppColors.highlight,
      AppColors.highlightSoft,
      routeName: RouteName.noticesScreenName,
    ),
    ServiceItem(
      Icons.event_rounded,
      'Events',
      AppColors.pink,
      AppColors.pinkSoft,
      routeName: RouteName.eventScreenName,
    ),
  ];

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SectionHeader('Quick services'),
      GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.05,
        children: _items,
      ),
    ],
  );
}

class ServiceItem extends StatelessWidget {
  const ServiceItem(
    this.icon,
    this.label,
    this.color,
    this.bg, {
    super.key,
    required this.routeName,
  });
  final IconData icon;
  final String label;
  final Color color, bg;
  final String routeName;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: const EdgeInsets.all(10),
    onTap: () {
      context.pushNamed(routeName);
    },
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconTile(icon, color, bg, size: 46),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}

class NoticeBoard extends StatelessWidget {
  const NoticeBoard({super.key});

  @override
  Widget build(BuildContext context) => const Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SectionHeader('Notice board', action: 'See all'),
      PinnedNotice(),
      SizedBox(height: 12),
      NoticeTile(
        Icons.beach_access_rounded,
        'Holiday on 15th Dec',
        'Administration',
        '2h ago',
        AppColors.success,
        AppColors.successSoft,
      ),
      NoticeTile(
        Icons.science_rounded,
        'Lab internal schedule',
        'CSE Dept',
        'Yesterday',
        AppColors.secondary,
        AppColors.secondarySoft,
      ),
    ],
  );
}

class PinnedNotice extends StatelessWidget {
  const PinnedNotice({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      gradient: AppColors.heroGradient,
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: AppColors.border),
    ),
    child: const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.push_pin_rounded, size: 18, color: AppColors.accent),
            SizedBox(width: 6),
            Text(
              'PINNED',
              style: TextStyle(
                color: AppColors.accent,
                fontSize: 11.5,
                letterSpacing: 1,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Text(
          'Mid-semester exam schedule released',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 4),
        Text(
          'Exams begin 18th Dec. Check your hall ticket and seating plan.',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 13,
            height: 1.35,
          ),
        ),
      ],
    ),
  );
}

class NoticeTile extends StatelessWidget {
  const NoticeTile(
    this.icon,
    this.title,
    this.dept,
    this.time,
    this.color,
    this.bg, {
    super.key,
  });
  final IconData icon;
  final String title, dept, time;
  final Color color, bg;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: AppCard(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          IconTile(icon, color, bg, size: 44),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  dept,
                  style: const TextStyle(
                    color: AppColors.textHint,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: const TextStyle(color: AppColors.textHint, fontSize: 12),
          ),
        ],
      ),
    ),
  );
}

enum LectureStatus { done, live, upcoming }

class TodayTimetable extends StatelessWidget {
  const TodayTimetable({super.key});

  @override
  Widget build(BuildContext context) => const Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SectionHeader("Today's timetable", action: 'Weekly'),
      TimetableTile(
        'Operating Systems',
        '09:00 - 10:00',
        'Room 101 • Prof. Rao',
        LectureStatus.done,
      ),
      TimetableTile(
        'Data Structures',
        '10:15 - 11:15',
        'Room 204 • Prof. Sharma',
        LectureStatus.live,
      ),
      TimetableTile(
        'DBMS Lab',
        '11:30 - 01:30',
        'Lab 3 • Prof. Iyer',
        LectureStatus.upcoming,
      ),
      TimetableTile(
        'Mathematics',
        '02:15 - 03:15',
        'Room 110 • Prof. Das',
        LectureStatus.upcoming,
        last: true,
      ),
    ],
  );
}

class TimetableTile extends StatelessWidget {
  const TimetableTile(
    this.subject,
    this.time,
    this.meta,
    this.status, {
    super.key,
    this.last = false,
  });
  final String subject, time, meta;
  final LectureStatus status;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final live = status == LectureStatus.live;
    final color = switch (status) {
      LectureStatus.done => AppColors.success,
      LectureStatus.live => AppColors.accent,
      LectureStatus.upcoming => AppColors.textHint,
    };
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 22,
            child: Column(
              children: [
                const SizedBox(height: 18),
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: live ? color : AppColors.surface,
                    shape: BoxShape.circle,
                    border: Border.all(color: color, width: 3),
                  ),
                ),
                if (!last)
                  Expanded(
                    child: Container(width: 2, color: AppColors.divider),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AppCard(
                color: live ? AppColors.accentSoft : AppColors.surface,
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            subject,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            meta,
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12.5,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(
                                Icons.access_time_rounded,
                                size: 14,
                                color: AppColors.textHint,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                time,
                                style: const TextStyle(
                                  color: AppColors.textHint,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    if (live)
                      const StatusChip(
                        'Live',
                        AppColors.textOnPrimary,
                        AppColors.accent,
                      ),
                    if (status == LectureStatus.done)
                      const StatusChip(
                        'Done',
                        AppColors.success,
                        AppColors.successSoft,
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AssignmentsSection extends StatelessWidget {
  const AssignmentsSection({super.key});

  @override
  Widget build(BuildContext context) => const Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SectionHeader('Pending assignments', action: '3 pending'),
      AssignmentTile(
        'DSA Assignment 4',
        'Data Structures',
        'Due today',
        AppColors.error,
        AppColors.errorSoft,
      ),
      AssignmentTile(
        'ER Diagram Design',
        'DBMS',
        'Due in 2 days',
        AppColors.warning,
        AppColors.warningSoft,
      ),
      AssignmentTile(
        'Process Scheduling',
        'Operating Systems',
        'Due in 5 days',
        AppColors.success,
        AppColors.successSoft,
      ),
    ],
  );
}

class AssignmentTile extends StatelessWidget {
  const AssignmentTile(
    this.title,
    this.subject,
    this.due,
    this.color,
    this.bg, {
    super.key,
  });
  final String title, subject, due;
  final Color color, bg;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: AppCard(
      padding: const EdgeInsets.all(14),
      onTap: () {},
      child: Row(
        children: [
          IconTile(Icons.description_rounded, color, bg),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subject,
                  style: const TextStyle(
                    color: AppColors.textHint,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              StatusChip(due, color, bg),
              const SizedBox(height: 6),
              const Row(
                children: [
                  Icon(
                    Icons.upload_file_rounded,
                    size: 14,
                    color: AppColors.accent,
                  ),
                  SizedBox(width: 3),
                  Text(
                    'Upload',
                    style: TextStyle(
                      color: AppColors.accent,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

class ComplaintTrackerCard extends StatelessWidget {
  const ComplaintTrackerCard({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SectionHeader('Campus complaints', action: 'New complaint'),
      AppCard(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                IconTile(
                  Icons.electrical_services_rounded,
                  AppColors.warning,
                  AppColors.warningSoft,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Projector not working',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        '#CMP-2041 • Room 204',
                        style: TextStyle(
                          color: AppColors.textHint,
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  ),
                ),
                StatusChip(
                  'In progress',
                  AppColors.accent,
                  AppColors.accentSoft,
                ),
              ],
            ),
            const SizedBox(height: 18),
            const Row(
              children: [
                _Step('Submitted', true, first: true),
                _Step('Assigned', true),
                _Step('Resolved', false),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const CircleAvatar(
                  radius: 14,
                  backgroundColor: AppColors.secondarySoft,
                  child: Icon(
                    Icons.engineering_rounded,
                    size: 16,
                    color: AppColors.secondary,
                  ),
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Assigned to Ramesh (Electrician)',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12.5,
                    ),
                  ),
                ),
                Text(
                  'Track',
                  style: TextStyle(
                    color: AppColors.accent,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ],
  );
}

class _Step extends StatelessWidget {
  const _Step(this.label, this.done, {this.first = false});
  final String label;
  final bool done;
  final bool first;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                height: 3,
                color: first
                    ? Colors.transparent
                    : (done ? AppColors.accent : AppColors.divider),
              ),
            ),
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                gradient: done ? AppColors.primaryGradient : null,
                color: done ? null : AppColors.divider,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_rounded,
                size: 14,
                color: done ? AppColors.textOnPrimary : AppColors.surface,
              ),
            ),
            Expanded(child: Container(height: 3, color: Colors.transparent)),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            color: done ? AppColors.textPrimary : AppColors.textHint,
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );
}

class EventsSection extends StatelessWidget {
  const EventsSection({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SectionHeader('Upcoming events', action: 'View all'),
      SizedBox(
        height: 128,
        child: ListView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          children: const [
            EventCard('12', 'DEC', 'Tech Fest 2026', 'Main Auditorium'),
            EventCard('20', 'DEC', 'Annual Sports Day', 'College Ground'),
            EventCard('28', 'DEC', 'Cultural Night', 'Open Theatre'),
          ],
        ),
      ),
    ],
  );
}

class EventCard extends StatelessWidget {
  const EventCard(this.day, this.month, this.title, this.place, {super.key});
  final String day, month, title, place;

  @override
  Widget build(BuildContext context) => Container(
    width: 230,
    margin: const EdgeInsets.only(right: 12),
    child: AppCard(
      padding: const EdgeInsets.all(14),
      onTap: () {},
      child: Row(
        children: [
          Container(
            width: 58,
            decoration: BoxDecoration(
              gradient: AppColors.accentGradient,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  day,
                  style: const TextStyle(
                    color: AppColors.textOnPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  month,
                  style: const TextStyle(
                    color: AppColors.onPrimaryMuted,
                    fontSize: 11.5,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.place_rounded,
                      size: 14,
                      color: AppColors.pink,
                    ),
                    const SizedBox(width: 3),
                    Expanded(
                      child: Text(
                        place,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.textHint,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
