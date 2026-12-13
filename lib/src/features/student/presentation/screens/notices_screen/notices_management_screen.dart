import 'package:flutter/material.dart';

import '../../../../../core/constants/app_colors.dart';

/* ───────────────────────── MODELS + DATA ───────────────────────── */

class NoticeSource {
  const NoticeSource(this.label, this.icon, this.color, this.bg);
  final String label;
  final IconData icon;
  final Color color, bg;
}

const _admin = NoticeSource(
  'Admin',
  Icons.admin_panel_settings_rounded,
  AppColors.accent,
  AppColors.accentSoft,
);
const _faculty = NoticeSource(
  'Faculty',
  Icons.school_rounded,
  AppColors.secondary,
  AppColors.secondarySoft,
);
const _office = NoticeSource(
  'Administrative',
  Icons.assignment_ind_rounded,
  AppColors.warning,
  AppColors.warningSoft,
);
const _exam = NoticeSource(
  'Exam Cell',
  Icons.quiz_rounded,
  AppColors.error,
  AppColors.errorSoft,
);
const _placement = NoticeSource(
  'Placement',
  Icons.work_rounded,
  AppColors.success,
  AppColors.successSoft,
);
const _hostel = NoticeSource(
  'Hostel',
  Icons.apartment_rounded,
  AppColors.pink,
  AppColors.pinkSoft,
);
const _library = NoticeSource(
  'Library',
  Icons.local_library_rounded,
  AppColors.highlight,
  AppColors.highlightSoft,
);

const _sources = <NoticeSource>[
  _admin,
  _faculty,
  _office,
  _exam,
  _placement,
  _hostel,
  _library,
];

class NoticeItem {
  const NoticeItem({
    required this.id,
    required this.title,
    required this.body,
    required this.source,
    required this.sender,
    required this.role,
    required this.date,
    required this.group,
    this.urgent = false,
    this.pinned = false,
    this.attachments = const [],
  });
  final int id;
  final String title, body, sender, role, date, group;
  final NoticeSource source;
  final bool urgent, pinned;
  final List<String> attachments;
}

const _groups = ['Today', 'Yesterday', 'Earlier'];

const _notices = <NoticeItem>[
  NoticeItem(
    id: 1,
    title: 'Mid-semester exam schedule released',
    body: 'The mid-semester examinations for all B.Tech programmes will begin on 18th December. Students must carry their ID card and hall ticket.\n\nSeating plans will be displayed on the notice board and in the app one day before each exam. Any clash in the timetable must be reported to the exam cell before 15th December.',
    source: _exam,
    sender: 'Dr. R. Kulkarni',
    role: 'Controller of Examinations',
    date: 'Today, 10:15 AM',
    group: 'Today',
    urgent: true,
    pinned: true,
    attachments: ['Exam_Timetable.pdf • 1.2 MB', 'Seating_Plan.pdf • 640 KB'],
  ),
  NoticeItem(
    id: 2,
    title: 'Holiday declared on 15th December',
    body: 'The college will remain closed on 15th December on account of a local festival. All lectures and labs scheduled for the day will be rescheduled and communicated by respective departments.',
    source: _admin,
    sender: 'Principal Office',
    role: 'Administration',
    date: 'Today, 09:00 AM',
    group: 'Today',
    pinned: true,
  ),
  NoticeItem(
    id: 3,
    title: 'DSA Assignment 4 deadline extended',
    body: 'The submission deadline for Assignment 4 has been extended to 16th December, 11:59 PM. Upload the solution as a single PDF on the assignment portal.',
    source: _faculty,
    sender: 'Prof. Sharma',
    role: 'Computer Science Dept.',
    date: 'Today, 08:20 AM',
    group: 'Today',
    attachments: ['Assignment_4.pdf • 410 KB'],
  ),
  NoticeItem(
    id: 4,
    title: 'Bonafide certificate: new request process',
    body: 'From this week, bonafide and transfer certificate requests must be submitted through the app. Physical applications at the office will no longer be accepted. Processing time is 2 working days.',
    source: _office,
    sender: 'Mrs. Deshmukh',
    role: 'Administrative Office',
    date: 'Yesterday, 4:30 PM',
    group: 'Yesterday',
  ),
  NoticeItem(
    id: 5,
    title: 'Campus placement drive: TechNova',
    body: 'TechNova will conduct an on-campus drive for final-year students on 20th December. Eligibility: 7.0 CGPA and no active backlogs. Register before 17th December.',
    source: _placement,
    sender: 'Placement Cell',
    role: 'Training & Placement',
    date: 'Yesterday, 12:10 PM',
    group: 'Yesterday',
    attachments: ['Job_Description.pdf • 320 KB'],
  ),
  NoticeItem(
    id: 6,
    title: 'Hostel mess timing change',
    body: 'Dinner timing in the hostel mess is revised to 7:30 PM - 9:30 PM starting Monday. Breakfast and lunch timings remain unchanged.',
    source: _hostel,
    sender: 'Warden Office',
    role: 'Boys Hostel',
    date: 'Yesterday, 9:45 AM',
    group: 'Yesterday',
  ),
  NoticeItem(
    id: 7,
    title: 'Library book return reminder',
    body: 'Students with overdue books must return them by 20th December to avoid fines. The library will stay open until 8 PM during the exam week.',
    source: _library,
    sender: 'Central Library',
    role: 'Library Dept.',
    date: '10 Dec, 2:00 PM',
    group: 'Earlier',
  ),
];

class NoticesScreen extends StatefulWidget {
  const NoticesScreen({super.key});

  @override
  State<NoticesScreen> createState() => _NoticesScreenState();
}

class _NoticesScreenState extends State<NoticesScreen> {
  int _tab = 0;
  int _src = 0;
  final Set<int> _read = {3, 4, 6, 7};
  final Set<int> _saved = {5};

  void _open(NoticeItem n) {
    setState(() => _read.add(n.id));
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NoticeDetailScreen(
          notice: n,
          initiallySaved: _saved.contains(n.id),
          onSaveChanged: (v) =>
              setState(() => v ? _saved.add(n.id) : _saved.remove(n.id)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visible = _notices.where((n) {
      final tabOk =
          _tab == 0 ||
          (_tab == 1 && !_read.contains(n.id)) ||
          (_tab == 2 && _saved.contains(n.id));
      final srcOk = _src == 0 || n.source == _sources[_src - 1];
      return tabOk && srcOk;
    }).toList();
    final pinned = visible.where((n) => n.pinned).toList();
    final rest = visible.where((n) => !n.pinned).toList();
    final unread = _notices.where((n) => !_read.contains(n.id)).length;

    final children = <Widget>[];
    if (pinned.isNotEmpty) {
      children.add(
        const NoticeGroupLabel('Pinned', icon: Icons.push_pin_rounded),
      );
      for (final n in pinned) {
        children.add(
          PinnedNoticeCard(
            notice: n,
            read: _read.contains(n.id),
            onTap: () => _open(n),
          ),
        );
        children.add(const SizedBox(height: 12));
      }
    }
    for (final g in _groups) {
      final items = rest.where((n) => n.group == g).toList();
      if (items.isEmpty) continue;
      children.add(NoticeGroupLabel(g));
      for (final n in items) {
        children.add(
          NoticeCard(
            notice: n,
            read: _read.contains(n.id),
            saved: _saved.contains(n.id),
            onTap: () => _open(n),
            onSave: () => setState(
              () => _saved.contains(n.id)
                  ? _saved.remove(n.id)
                  : _saved.add(n.id),
            ),
          ),
        );
        children.add(const SizedBox(height: 12));
      }
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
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
            bottom: 100,
            left: -90,
            child: _Orb(220, AppColors.orbCyan),
          ),
          SafeArea(
            child: Column(
              children: [
                NoticesHeader(unread: unread),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _SegTabs(
                    labels: const ['All', 'Unread', 'Saved'],
                    selected: _tab,
                    onChanged: (i) => setState(() => _tab = i),
                  ),
                ),
                const SizedBox(height: 14),
                SourceChips(
                  selected: _src,
                  onChanged: (i) => setState(() => _src = i),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: visible.isEmpty
                      ? const NoticeEmptyState()
                      : ListView(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                          children: children,
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class NoticesHeader extends StatelessWidget {
  const NoticesHeader({super.key, required this.unread});
  final int unread;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
    child: Row(
      children: [
        _RoundButton(
          Icons.arrow_back_ios_new_rounded,
          () => Navigator.maybePop(context),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Notices',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                unread == 0
                    ? 'You are all caught up'
                    : '$unread unread notices',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
        _RoundButton(Icons.search_rounded, () {}),
      ],
    ),
  );
}

class SourceChips extends StatelessWidget {
  const SourceChips({
    super.key,
    required this.selected,
    required this.onChanged,
  });
  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 42,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: _sources.length + 1,
      separatorBuilder: (_, _) => const SizedBox(width: 8),
      itemBuilder: (_, i) {
        final on = i == selected;
        final src = i == 0 ? null : _sources[i - 1];
        return GestureDetector(
          onTap: () => onChanged(i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: on ? AppColors.accent : AppColors.surface,
              borderRadius: BorderRadius.circular(21),
              border: Border.all(
                color: on ? AppColors.accent : AppColors.border,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  src?.icon ?? Icons.apps_rounded,
                  size: 16,
                  color: on
                      ? AppColors.textOnPrimary
                      : (src?.color ?? AppColors.accent),
                ),
                const SizedBox(width: 6),
                Text(
                  src?.label ?? 'All',
                  style: TextStyle(
                    color: on
                        ? AppColors.textOnPrimary
                        : AppColors.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}

class NoticeGroupLabel extends StatelessWidget {
  const NoticeGroupLabel(this.text, {super.key, this.icon});
  final String text;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 8, bottom: 12),
    child: Row(
      children: [
        if (icon != null) ...[
          Icon(icon, size: 16, color: AppColors.accent),
          const SizedBox(width: 6),
        ],
        Text(
          text.toUpperCase(),
          style: const TextStyle(
            color: AppColors.textHint,
            fontSize: 12,
            letterSpacing: 1,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    ),
  );
}

class PinnedNoticeCard extends StatelessWidget {
  const PinnedNoticeCard({
    super.key,
    required this.notice,
    required this.read,
    required this.onTap,
  });
  final NoticeItem notice;
  final bool read;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(26),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowStrong,
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -50,
            top: -60,
            child: Container(
              width: 140,
              height: 140,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.onPrimaryFaint,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.onPrimaryFaint,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          notice.source.icon,
                          size: 14,
                          color: AppColors.highlight,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          notice.source.label,
                          style: const TextStyle(
                            color: AppColors.textOnPrimary,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  if (notice.urgent)
                    const _Pill(
                      'URGENT',
                      AppColors.textOnPrimary,
                      AppColors.error,
                    ),
                  if (!read) ...[
                    const SizedBox(width: 8),
                    Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: AppColors.highlight,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 14),
              Text(
                notice.title,
                style: const TextStyle(
                  color: AppColors.textOnPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                notice.body,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.onPrimaryMuted,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  const Icon(
                    Icons.push_pin_rounded,
                    size: 14,
                    color: AppColors.onPrimaryMuted,
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      '${notice.sender} • ${notice.date}',
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.onPrimaryMuted,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  if (notice.attachments.isNotEmpty) ...[
                    const Icon(
                      Icons.attach_file_rounded,
                      size: 15,
                      color: AppColors.onPrimaryMuted,
                    ),
                    Text(
                      '${notice.attachments.length}',
                      style: const TextStyle(
                        color: AppColors.onPrimaryMuted,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.read,
    required this.saved,
    required this.onTap,
    required this.onSave,
  });
  final NoticeItem notice;
  final bool read, saved;
  final VoidCallback onTap, onSave;

  @override
  Widget build(BuildContext context) {
    final s = notice.source;
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: read ? AppColors.divider : AppColors.border,
            ),
            boxShadow: const [
              BoxShadow(
                color: AppColors.cardShadow,
                blurRadius: 18,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  _IconTile(s.icon, s.color, s.bg, size: 50),
                  if (!read)
                    Positioned(
                      top: -3,
                      right: -3,
                      child: Container(
                        width: 13,
                        height: 13,
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.surface,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            notice.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 14.5,
                              height: 1.3,
                              fontWeight: read
                                  ? FontWeight.w700
                                  : FontWeight.w800,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: onSave,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 6),
                            child: Icon(
                              saved
                                  ? Icons.bookmark_rounded
                                  : Icons.bookmark_border_rounded,
                              size: 21,
                              color: saved
                                  ? AppColors.accent
                                  : AppColors.textHint,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notice.body,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12.5,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _Pill(s.label, s.color, s.bg),
                        if (notice.urgent) ...[
                          const SizedBox(width: 6),
                          const _Pill(
                            'Urgent',
                            AppColors.error,
                            AppColors.errorSoft,
                          ),
                        ],
                        const Spacer(),
                        if (notice.attachments.isNotEmpty) ...[
                          const Icon(
                            Icons.attach_file_rounded,
                            size: 14,
                            color: AppColors.textHint,
                          ),
                          const SizedBox(width: 2),
                        ],
                        Text(
                          notice.date.split(',').first,
                          style: const TextStyle(
                            color: AppColors.textHint,
                            fontSize: 11.5,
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
      ),
    );
  }
}

class NoticeEmptyState extends StatelessWidget {
  const NoticeEmptyState({super.key});

  @override
  Widget build(BuildContext context) => const Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _IconTile(
          Icons.notifications_off_rounded,
          AppColors.accent,
          AppColors.accentSoft,
          size: 72,
        ),
        SizedBox(height: 14),
        Text(
          'No notices here',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 4),
        Text(
          'Try another filter or check back later.',
          style: TextStyle(color: AppColors.textHint, fontSize: 13),
        ),
      ],
    ),
  );
}

class NoticeDetailScreen extends StatefulWidget {
  const NoticeDetailScreen({
    super.key,
    required this.notice,
    required this.initiallySaved,
    required this.onSaveChanged,
  });
  final NoticeItem notice;
  final bool initiallySaved;
  final ValueChanged<bool> onSaveChanged;

  @override
  State<NoticeDetailScreen> createState() => _NoticeDetailScreenState();
}

class _NoticeDetailScreenState extends State<NoticeDetailScreen> {
  late bool _saved = widget.initiallySaved;
  bool _ack = false;

  @override
  Widget build(BuildContext context) {
    final n = widget.notice;
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: AppColors.cardShadow,
              blurRadius: 20,
              offset: Offset(0, -6),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
            child: _GradBtn(
              label: _ack ? 'Acknowledged' : 'Acknowledge notice',
              icon: _ack ? Icons.check_circle_rounded : Icons.done_all_rounded,
              onTap: () => setState(() => _ack = true),
            ),
          ),
        ),
      ),
      body: DecoratedBox(
        decoration: const BoxDecoration(gradient: AppColors.pageGradient),
        child: ListView(
          padding: const EdgeInsets.only(bottom: 20),
          children: [
            NoticeDetailHeader(
              notice: n,
              saved: _saved,
              onSave: () {
                setState(() => _saved = !_saved);
                widget.onSaveChanged(_saved);
              },
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (n.urgent) ...[
                    const UrgentBanner(),
                    const SizedBox(height: 14),
                  ],
                  _Card(
                    child: Text(
                      n.body,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                  ),
                  if (n.attachments.isNotEmpty) ...[
                    const SizedBox(height: 22),
                    const Text(
                      'Attachments',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    for (final a in n.attachments) AttachmentTile(label: a),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NoticeDetailHeader extends StatelessWidget {
  const NoticeDetailHeader({
    super.key,
    required this.notice,
    required this.saved,
    required this.onSave,
  });
  final NoticeItem notice;
  final bool saved;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.only(bottom: 26),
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
    child: SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _HeaderBtn(
                  Icons.arrow_back_ios_new_rounded,
                  () => Navigator.maybePop(context),
                ),
                const Spacer(),
                _HeaderBtn(
                  saved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  onSave,
                ),
                const SizedBox(width: 10),
                _HeaderBtn(Icons.share_rounded, () {}),
              ],
            ),
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.onPrimaryFaint,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              notice.source.icon,
                              size: 15,
                              color: AppColors.highlight,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              notice.source.label,
                              style: const TextStyle(
                                color: AppColors.textOnPrimary,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (notice.pinned) ...[
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.push_pin_rounded,
                          size: 16,
                          color: AppColors.onPrimaryMuted,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    notice.title,
                    style: const TextStyle(
                      color: AppColors.textOnPrimary,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: AppColors.surface,
                        child: Text(
                          notice.sender[0],
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              notice.sender,
                              style: const TextStyle(
                                color: AppColors.textOnPrimary,
                                fontSize: 14.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              notice.role,
                              style: const TextStyle(
                                color: AppColors.onPrimaryMuted,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        notice.date,
                        style: const TextStyle(
                          color: AppColors.onPrimaryMuted,
                          fontSize: 11.5,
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
    ),
  );
}

class UrgentBanner extends StatelessWidget {
  const UrgentBanner({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: AppColors.errorSoft,
      borderRadius: BorderRadius.circular(18),
    ),
    child: const Row(
      children: [
        Icon(Icons.priority_high_rounded, size: 20, color: AppColors.error),
        SizedBox(width: 10),
        Expanded(
          child: Text(
            'Urgent notice. Please read carefully and acknowledge.',
            style: TextStyle(
              color: AppColors.error,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    ),
  );
}

class AttachmentTile extends StatelessWidget {
  const AttachmentTile({super.key, required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final parts = label.split(' • ');
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.divider),
        boxShadow: const [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          const _IconTile(
            Icons.picture_as_pdf_rounded,
            AppColors.error,
            AppColors.errorSoft,
            size: 44,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  parts.first,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (parts.length > 1)
                  Text(
                    parts[1],
                    style: const TextStyle(
                      color: AppColors.textHint,
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ),
          const _IconTile(
            Icons.download_rounded,
            AppColors.accent,
            AppColors.accentSoft,
            size: 40,
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill(this.text, this.color, this.bg);
  final String text;
  final Color color, bg;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      text,
      style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w800),
    ),
  );
}

class _SegTabs extends StatelessWidget {
  const _SegTabs({
    required this.labels,
    required this.selected,
    required this.onChanged,
  });
  final List<String> labels;
  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(5),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: AppColors.border),
      boxShadow: const [
        BoxShadow(
          color: AppColors.cardShadow,
          blurRadius: 16,
          offset: Offset(0, 6),
        ),
      ],
    ),
    child: Row(
      children: List.generate(labels.length, (i) {
        final on = i == selected;
        return Expanded(
          child: GestureDetector(
            onTap: () => onChanged(i),
            behavior: HitTestBehavior.opaque,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.symmetric(vertical: 11),
              decoration: BoxDecoration(
                gradient: on ? AppColors.primaryGradient : null,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Text(
                  labels[i],
                  style: TextStyle(
                    color: on
                        ? AppColors.textOnPrimary
                        : AppColors.textSecondary,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    ),
  );
}

class _GradBtn extends StatelessWidget {
  const _GradBtn({
    required this.label,
    required this.icon,
    required this.onTap,
  });
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Container(
    height: 54,
    decoration: BoxDecoration(
      gradient: AppColors.primaryGradient,
      borderRadius: BorderRadius.circular(18),
      boxShadow: const [
        BoxShadow(
          color: AppColors.shadowSoft,
          blurRadius: 18,
          offset: Offset(0, 8),
        ),
      ],
    ),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.textOnPrimary, size: 19),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textOnPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _HeaderBtn extends StatelessWidget {
  const _HeaderBtn(this.icon, this.onTap);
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
      child: Icon(icon, size: 19, color: AppColors.textOnPrimary),
    ),
  );
}

class _RoundButton extends StatelessWidget {
  const _RoundButton(this.icon, this.onTap);
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.glass,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.glassBorder),
        boxShadow: const [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Icon(icon, size: 19, color: AppColors.primary),
    ),
  );
}

class _Card extends StatelessWidget {
  const _Card({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(18),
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
