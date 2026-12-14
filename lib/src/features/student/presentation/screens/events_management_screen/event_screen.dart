import 'package:flutter/material.dart';

import '../../../../../core/constants/app_colors.dart';

/* ───────────────────────── MODELS + DATA ───────────────────────── */

class EventCategory {
  const EventCategory(this.label, this.icon, this.color, this.bg);
  final String label;
  final IconData icon;
  final Color color, bg;
}

const _technical = EventCategory(
  'Technical',
  Icons.code_rounded,
  AppColors.accent,
  AppColors.accentSoft,
);
const _cultural = EventCategory(
  'Cultural',
  Icons.palette_rounded,
  AppColors.pink,
  AppColors.pinkSoft,
);
const _sports = EventCategory(
  'Sports',
  Icons.sports_soccer_rounded,
  AppColors.success,
  AppColors.successSoft,
);
const _workshop = EventCategory(
  'Workshop',
  Icons.build_rounded,
  AppColors.warning,
  AppColors.warningSoft,
);
const _seminar = EventCategory(
  'Seminar',
  Icons.mic_rounded,
  AppColors.secondary,
  AppColors.secondarySoft,
);
const _club = EventCategory(
  'Club',
  Icons.groups_rounded,
  AppColors.highlight,
  AppColors.highlightSoft,
);

const _categories = <EventCategory>[
  _technical,
  _cultural,
  _sports,
  _workshop,
  _seminar,
  _club,
];

class EventActivity {
  const EventActivity(this.title, this.time, this.venue, this.icon);
  final String title, time, venue;
  final IconData icon;
}

class EventItem {
  const EventItem({
    required this.id,
    required this.title,
    required this.tagline,
    required this.category,
    required this.day,
    required this.month,
    required this.fullDate,
    required this.time,
    required this.venue,
    required this.organizer,
    required this.about,
    required this.seats,
    required this.taken,
    required this.fee,
    this.featured = false,
    this.past = false,
    this.activities = const [],
  });
  final int id, seats, taken;
  final String title,
      tagline,
      day,
      month,
      fullDate,
      time,
      venue,
      organizer,
      about,
      fee;
  final EventCategory category;
  final bool featured, past;
  final List<EventActivity> activities;
}

const _events = <EventItem>[
  EventItem(
    id: 1,
    title: 'Tech Fest 2026',
    tagline: 'Build. Compete. Celebrate technology.',
    category: _technical,
    day: '22',
    month: 'DEC',
    fullDate: 'Tuesday, 22 December 2026',
    time: '9:00 AM - 5:00 PM',
    venue: 'Main Auditorium',
    organizer: 'Student Council',
    about: 'The biggest technical festival of the year with hackathons, robotics, project exhibitions and gaming. Open to all departments. Winners receive certificates and prizes worth ₹1,00,000.',
    seats: 500,
    taken: 342,
    fee: 'Free',
    featured: true,
    activities: [
      EventActivity(
        '24h Hackathon',
        '10:00 AM',
        'Lab 3',
        Icons.terminal_rounded,
      ),
      EventActivity(
        'Robo Race',
        '12:30 PM',
        'College Ground',
        Icons.precision_manufacturing_rounded,
      ),
      EventActivity(
        'Project Expo',
        '2:00 PM',
        'Main Auditorium',
        Icons.lightbulb_rounded,
      ),
      EventActivity(
        'Gaming Arena',
        '4:00 PM',
        'Seminar Hall',
        Icons.sports_esports_rounded,
      ),
    ],
  ),
  EventItem(
    id: 2,
    title: 'Annual Sports Day',
    tagline: 'Run for the colours of your department.',
    category: _sports,
    day: '28',
    month: 'DEC',
    fullDate: 'Monday, 28 December 2026',
    time: '8:00 AM - 4:00 PM',
    venue: 'College Ground',
    organizer: 'Sports Department',
    about: 'Inter-department athletics, cricket, football and relay races. Register for the events you want to play in and report to the sports desk 30 minutes before your event.',
    seats: 300,
    taken: 120,
    fee: 'Free',
    featured: true,
    activities: [
      EventActivity(
        '100m Sprint',
        '8:30 AM',
        'Track',
        Icons.directions_run_rounded,
      ),
      EventActivity(
        'Football',
        '10:30 AM',
        'Main Field',
        Icons.sports_soccer_rounded,
      ),
      EventActivity('Relay Race', '2:00 PM', 'Track', Icons.timer_rounded),
    ],
  ),
  EventItem(
    id: 3,
    title: 'Cultural Night',
    tagline: 'An evening of music, dance and drama.',
    category: _cultural,
    day: '30',
    month: 'DEC',
    fullDate: 'Wednesday, 30 December 2026',
    time: '6:00 PM - 10:00 PM',
    venue: 'Open Air Theatre',
    organizer: 'Cultural Committee',
    about: 'Showcase your talent in singing, dancing, stand-up and theatre. Auditions are open until 24th December. Audience entry is free for all students.',
    seats: 800,
    taken: 410,
    fee: '₹50',
    featured: true,
    activities: [
      EventActivity(
        'Battle of Bands',
        '6:30 PM',
        'Main Stage',
        Icons.music_note_rounded,
      ),
      EventActivity(
        'Group Dance',
        '8:00 PM',
        'Main Stage',
        Icons.nightlife_rounded,
      ),
      EventActivity(
        'Stand-up Open Mic',
        '9:00 PM',
        'Side Stage',
        Icons.mic_external_on_rounded,
      ),
    ],
  ),
  EventItem(
    id: 4,
    title: 'AI & ML Workshop',
    tagline: 'Hands-on session with industry experts.',
    category: _workshop,
    day: '18',
    month: 'DEC',
    fullDate: 'Friday, 18 December 2026',
    time: '10:00 AM - 1:00 PM',
    venue: 'Computer Lab 2',
    organizer: 'CSE Department',
    about: 'Learn to build and deploy a small machine learning model. Bring your laptop. Limited seats, certificate provided on completion.',
    seats: 60,
    taken: 54,
    fee: '₹100',
    activities: [
      EventActivity(
        'Intro to ML',
        '10:00 AM',
        'Lab 2',
        Icons.psychology_rounded,
      ),
      EventActivity(
        'Live model building',
        '11:15 AM',
        'Lab 2',
        Icons.memory_rounded,
      ),
    ],
  ),
  EventItem(
    id: 5,
    title: 'Startup Talk with Founders',
    tagline: 'Hear how campus ideas become companies.',
    category: _seminar,
    day: '19',
    month: 'DEC',
    fullDate: 'Saturday, 19 December 2026',
    time: '3:00 PM - 5:00 PM',
    venue: 'Seminar Hall',
    organizer: 'E-Cell',
    about: 'Two alumni founders share their journey, funding lessons and mistakes. Includes a Q&A and networking session.',
    seats: 200,
    taken: 90,
    fee: 'Free',
    activities: [
      EventActivity(
        'Keynote',
        '3:00 PM',
        'Seminar Hall',
        Icons.record_voice_over_rounded,
      ),
      EventActivity(
        'Q&A and networking',
        '4:15 PM',
        'Foyer',
        Icons.forum_rounded,
      ),
    ],
  ),
  EventItem(
    id: 6,
    title: 'Freshers Welcome Party',
    tagline: 'Welcoming the new batch.',
    category: _cultural,
    day: '02',
    month: 'DEC',
    fullDate: 'Wednesday, 2 December 2026',
    time: '5:00 PM - 9:00 PM',
    venue: 'Open Air Theatre',
    organizer: 'Cultural Committee',
    about: 'A fun evening to welcome first-year students with performances and games.',
    seats: 400,
    taken: 400,
    fee: 'Free',
    past: true,
  ),
  EventItem(
    id: 7,
    title: 'Blood Donation Camp',
    tagline: 'Donate blood, save lives.',
    category: _club,
    day: '26',
    month: 'NOV',
    fullDate: 'Thursday, 26 November 2026',
    time: '9:00 AM - 2:00 PM',
    venue: 'Medical Room',
    organizer: 'NSS Unit',
    about: 'Annual blood donation drive with the city blood bank. Thank you to all donors.',
    seats: 150,
    taken: 132,
    fee: 'Free',
    past: true,
  ),
];

/* ───────────────────────── EVENTS SCREEN ───────────────────────── */

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  int _tab = 0;
  int _cat = 0; // 0 = all
  final Set<int> _registered = {4};

  void _open(EventItem e) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EventDetailScreen(
          event: e,
          registered: _registered.contains(e.id),
          onRegistered: () => setState(() => _registered.add(e.id)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final featured = _events.where((e) => e.featured && !e.past).toList();
    final visible = _events.where((e) {
      final tabOk =
          (_tab == 0 && !e.past) ||
          (_tab == 1 && _registered.contains(e.id) && !e.past) ||
          (_tab == 2 && e.past);
      final catOk = _cat == 0 || e.category == _categories[_cat - 1];
      return tabOk && catOk;
    }).toList();
    final upcoming = _events.where((e) => !e.past).length;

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
            top: 420,
            left: -90,
            child: _Orb(220, AppColors.orbPink),
          ),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 40),
              children: [
                EventsHeader(upcoming: upcoming),
                const SizedBox(height: 18),
                if (_tab == 0 && _cat == 0 && featured.isNotEmpty) ...[
                  SizedBox(
                    height: 190,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: featured.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 14),
                      itemBuilder: (_, i) => FeaturedEventCard(
                        event: featured[i],
                        onTap: () => _open(featured[i]),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _SegTabs(
                    labels: const ['Upcoming', 'Registered', 'Past'],
                    selected: _tab,
                    onChanged: (i) => setState(() => _tab = i),
                  ),
                ),
                const SizedBox(height: 14),
                EventCategoryChips(
                  selected: _cat,
                  onChanged: (i) => setState(() => _cat = i),
                ),
                const SizedBox(height: 16),
                if (visible.isEmpty)
                  const Padding(
                    padding: EdgeInsets.only(top: 40),
                    child: EventsEmptyState(),
                  )
                else
                  for (final e in visible)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                      child: EventCard(
                        event: e,
                        registered: _registered.contains(e.id),
                        onTap: () => _open(e),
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

class EventsHeader extends StatelessWidget {
  const EventsHeader({super.key, required this.upcoming});
  final int upcoming;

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
                'Events',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                '$upcoming upcoming on campus',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
        _RoundButton(Icons.calendar_month_rounded, () {}),
      ],
    ),
  );
}

class FeaturedEventCard extends StatelessWidget {
  const FeaturedEventCard({
    super.key,
    required this.event,
    required this.onTap,
  });
  final EventItem event;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: 300,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [event.category.color, AppColors.primary],
        ),
        borderRadius: BorderRadius.circular(28),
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
              width: 150,
              height: 150,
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
                          event.category.icon,
                          size: 14,
                          color: AppColors.textOnPrimary,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          event.category.label,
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
                  const Icon(
                    Icons.star_rounded,
                    color: AppColors.warning,
                    size: 20,
                  ),
                ],
              ),
              const Spacer(),
              Text(
                event.title,
                style: const TextStyle(
                  color: AppColors.textOnPrimary,
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                event.tagline,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.onPrimaryMuted,
                  fontSize: 12.5,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  const Icon(
                    Icons.calendar_today_rounded,
                    size: 14,
                    color: AppColors.onPrimaryMuted,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '${event.day} ${event.month}',
                    style: const TextStyle(
                      color: AppColors.textOnPrimary,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Icon(
                    Icons.place_rounded,
                    size: 14,
                    color: AppColors.onPrimaryMuted,
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      event.venue,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.textOnPrimary,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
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

class EventCategoryChips extends StatelessWidget {
  const EventCategoryChips({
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
      itemCount: _categories.length + 1,
      separatorBuilder: (_, __) => const SizedBox(width: 8),
      itemBuilder: (_, i) {
        final on = i == selected;
        final c = i == 0 ? null : _categories[i - 1];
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
                  c?.icon ?? Icons.apps_rounded,
                  size: 16,
                  color: on
                      ? AppColors.textOnPrimary
                      : (c?.color ?? AppColors.accent),
                ),
                const SizedBox(width: 6),
                Text(
                  c?.label ?? 'All',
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

class EventCard extends StatelessWidget {
  const EventCard({
    super.key,
    required this.event,
    required this.registered,
    required this.onTap,
  });
  final EventItem event;
  final bool registered;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = event.category;
    final left = event.seats - event.taken;
    final almostFull = !event.past && left <= 10;
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.divider),
            boxShadow: const [
              BoxShadow(
                color: AppColors.cardShadow,
                blurRadius: 18,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              EventDateBlock(
                day: event.day,
                month: event.month,
                color: c.color,
                size: 66,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _Pill(c.label, c.color, c.bg),
                        if (registered) ...[
                          const SizedBox(width: 6),
                          const _Pill(
                            'Registered',
                            AppColors.success,
                            AppColors.successSoft,
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      event.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    _MetaRow(
                      Icons.access_time_rounded,
                      event.time,
                      AppColors.textHint,
                    ),
                    const SizedBox(height: 3),
                    _MetaRow(Icons.place_rounded, event.venue, AppColors.pink),
                    const SizedBox(height: 8),
                    if (event.past)
                      Text(
                        '${event.taken} students attended',
                        style: const TextStyle(
                          color: AppColors.textHint,
                          fontSize: 12,
                        ),
                      )
                    else
                      Text(
                        almostFull
                            ? 'Only $left seats left!'
                            : '$left seats left',
                        style: TextStyle(
                          color: almostFull
                              ? AppColors.error
                              : AppColors.textHint,
                          fontSize: 12,
                          fontWeight: almostFull
                              ? FontWeight.w800
                              : FontWeight.w500,
                        ),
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

class EventDateBlock extends StatelessWidget {
  const EventDateBlock({
    super.key,
    required this.day,
    required this.month,
    required this.color,
    this.size = 66,
    this.light = false,
  });
  final String day, month;
  final Color color;
  final double size;
  final bool light;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size + 12,
    decoration: BoxDecoration(
      color: light ? AppColors.surface : null,
      gradient: light
          ? null
          : LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [color, AppColors.primary],
            ),
      borderRadius: BorderRadius.circular(size * 0.3),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          day,
          style: TextStyle(
            color: light ? color : AppColors.textOnPrimary,
            fontSize: size * 0.38,
            fontWeight: FontWeight.w800,
            height: 1,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          month,
          style: TextStyle(
            color: light ? AppColors.textHint : AppColors.onPrimaryMuted,
            fontSize: 11.5,
            letterSpacing: 1,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}

class EventsEmptyState extends StatelessWidget {
  const EventsEmptyState({super.key});

  @override
  Widget build(BuildContext context) => const Column(
    children: [
      _IconTile(
        Icons.event_busy_rounded,
        AppColors.accent,
        AppColors.accentSoft,
        size: 72,
      ),
      SizedBox(height: 14),
      Text(
        'No events found',
        style: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 17,
          fontWeight: FontWeight.w800,
        ),
      ),
      SizedBox(height: 4),
      Text(
        'Register for an event to see it here.',
        style: TextStyle(color: AppColors.textHint, fontSize: 13),
      ),
    ],
  );
}

/* ───────────────────────── EVENT DETAIL ───────────────────────── */

class EventDetailScreen extends StatefulWidget {
  const EventDetailScreen({
    super.key,
    required this.event,
    required this.registered,
    required this.onRegistered,
  });
  final EventItem event;
  final bool registered;
  final VoidCallback onRegistered;

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  late bool _registered = widget.registered;
  final Set<int> _joined = {};

  @override
  Widget build(BuildContext context) {
    final e = widget.event;
    final left = e.seats - e.taken;
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: e.past
          ? null
          : Container(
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
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'Entry fee',
                            style: TextStyle(
                              color: AppColors.textHint,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            e.fee,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: _registered
                            ? Container(
                                height: 54,
                                decoration: BoxDecoration(
                                  color: AppColors.successSoft,
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.check_circle_rounded,
                                      color: AppColors.success,
                                      size: 20,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      'You are registered',
                                      style: TextStyle(
                                        color: AppColors.success,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : _GradBtn(
                                label: left <= 0 ? 'Sold out' : 'Register now',
                                icon: Icons.confirmation_number_rounded,
                                onTap: () async {
                                  if (left <= 0) return;
                                  setState(() => _registered = true);
                                  widget.onRegistered();
                                  await showModalBottomSheet(
                                    context: context,
                                    backgroundColor: Colors.transparent,
                                    builder: (_) => EventTicketSheet(event: e),
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
      body: DecoratedBox(
        decoration: const BoxDecoration(gradient: AppColors.pageGradient),
        child: ListView(
          padding: const EdgeInsets.only(bottom: 20),
          children: [
            EventDetailHeader(event: e),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Card(
                    child: Column(
                      children: [
                        _InfoLine(
                          Icons.calendar_today_rounded,
                          'Date',
                          e.fullDate,
                          AppColors.accent,
                          AppColors.accentSoft,
                        ),
                        const Divider(height: 22, color: AppColors.divider),
                        _InfoLine(
                          Icons.access_time_rounded,
                          'Time',
                          e.time,
                          AppColors.warning,
                          AppColors.warningSoft,
                        ),
                        const Divider(height: 22, color: AppColors.divider),
                        _InfoLine(
                          Icons.place_rounded,
                          'Venue',
                          e.venue,
                          AppColors.pink,
                          AppColors.pinkSoft,
                        ),
                      ],
                    ),
                  ),
                  if (!e.past) ...[
                    const SizedBox(height: 14),
                    SeatsCard(taken: e.taken, seats: e.seats),
                  ],
                  const SizedBox(height: 22),
                  const _SectionTitle('About this event'),
                  _Card(
                    child: Text(
                      e.about,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                  ),
                  if (e.activities.isNotEmpty) ...[
                    const SizedBox(height: 22),
                    const _SectionTitle('Activities & schedule'),
                    for (int i = 0; i < e.activities.length; i++)
                      ActivityTile(
                        activity: e.activities[i],
                        color: e.category.color,
                        bg: e.category.bg,
                        joined: _joined.contains(i),
                        enabled: !e.past,
                        onToggle: () => setState(
                          () => _joined.contains(i)
                              ? _joined.remove(i)
                              : _joined.add(i),
                        ),
                      ),
                  ],
                  const SizedBox(height: 12),
                  _SectionTitle('Organised by'),
                  _Card(
                    child: Row(
                      children: [
                        _IconTile(
                          Icons.groups_rounded,
                          e.category.color,
                          e.category.bg,
                          size: 48,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            e.organizer,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.chat_bubble_outline_rounded,
                          color: AppColors.accent,
                        ),
                      ],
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

class EventDetailHeader extends StatelessWidget {
  const EventDetailHeader({super.key, required this.event});
  final EventItem event;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.only(bottom: 28),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [event.category.color, AppColors.primary],
      ),
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(40)),
      boxShadow: const [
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
                _HeaderBtn(Icons.share_rounded, () {}),
              ],
            ),
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Row(
                children: [
                  EventDateBlock(
                    day: event.day,
                    month: event.month,
                    color: event.category.color,
                    size: 76,
                    light: true,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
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
                                event.category.icon,
                                size: 14,
                                color: AppColors.textOnPrimary,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                event.past ? 'Completed' : event.category.label,
                                style: const TextStyle(
                                  color: AppColors.textOnPrimary,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          event.title,
                          style: const TextStyle(
                            color: AppColors.textOnPrimary,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          event.tagline,
                          style: const TextStyle(
                            color: AppColors.onPrimaryMuted,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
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

class SeatsCard extends StatelessWidget {
  const SeatsCard({super.key, required this.taken, required this.seats});
  final int taken, seats;

  @override
  Widget build(BuildContext context) {
    final left = seats - taken;
    return _Card(
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.event_seat_rounded,
                size: 18,
                color: AppColors.accent,
              ),
              const SizedBox(width: 8),
              const Text(
                'Registrations',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Text(
                '$taken / $seats',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: taken / seats,
              minHeight: 9,
              backgroundColor: AppColors.divider,
              valueColor: AlwaysStoppedAnimation(
                left <= 10 ? AppColors.error : AppColors.accent,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              left <= 0 ? 'No seats left' : '$left seats remaining',
              style: TextStyle(
                color: left <= 10 ? AppColors.error : AppColors.textHint,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ActivityTile extends StatelessWidget {
  const ActivityTile({
    super.key,
    required this.activity,
    required this.color,
    required this.bg,
    required this.joined,
    required this.enabled,
    required this.onToggle,
  });
  final EventActivity activity;
  final Color color, bg;
  final bool joined, enabled;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(
        color: joined ? color : AppColors.divider,
        width: joined ? 1.5 : 1,
      ),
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
        _IconTile(activity.icon, color, bg, size: 46),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                activity.title,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                '${activity.time} • ${activity.venue}',
                style: const TextStyle(color: AppColors.textHint, fontSize: 12),
              ),
            ],
          ),
        ),
        if (enabled)
          GestureDetector(
            onTap: onToggle,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: joined ? color : bg,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                joined ? 'Joined' : 'Join',
                style: TextStyle(
                  color: joined ? AppColors.textOnPrimary : color,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

class EventTicketSheet extends StatelessWidget {
  const EventTicketSheet({super.key, required this.event});
  final EventItem event;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.all(14),
    padding: const EdgeInsets.fromLTRB(24, 26, 24, 24),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(32),
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const _IconTile(
          Icons.check_circle_rounded,
          AppColors.success,
          AppColors.successSoft,
          size: 70,
        ),
        const SizedBox(height: 14),
        const Text(
          'Registration confirmed!',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          event.title,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 13.5,
          ),
        ),
        const SizedBox(height: 18),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.backgroundSoft,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.qr_code_2_rounded,
                  size: 56,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Entry pass',
                      style: TextStyle(color: AppColors.textHint, fontSize: 12),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '#EVT-${event.id}0${event.taken}',
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${event.day} ${event.month} • ${event.time.split(' - ').first}',
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        _GradBtn(
          label: 'Done',
          icon: Icons.done_rounded,
          onTap: () => Navigator.pop(context),
        ),
      ],
    ),
  );
}

/* ───────────────────────── SHARED (private) ───────────────────────── */

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Text(
      text,
      style: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 18,
        fontWeight: FontWeight.w800,
      ),
    ),
  );
}

class _MetaRow extends StatelessWidget {
  const _MetaRow(this.icon, this.text, this.color);
  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(icon, size: 14, color: color),
      const SizedBox(width: 5),
      Expanded(
        child: Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12.5,
          ),
        ),
      ),
    ],
  );
}

class _InfoLine extends StatelessWidget {
  const _InfoLine(this.icon, this.label, this.value, this.color, this.bg);
  final IconData icon;
  final String label, value;
  final Color color, bg;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      _IconTile(icon, color, bg, size: 42),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(color: AppColors.textHint, fontSize: 12),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    ],
  );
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
    padding: const EdgeInsets.all(16),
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
