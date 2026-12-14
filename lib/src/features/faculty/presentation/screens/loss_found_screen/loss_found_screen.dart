import 'package:compus_flow_app/src/core/constants/app_colors.dart';
import 'package:compus_flow_app/src/features/faculty/presentation/models/lost_found_item_model.dart';
import 'package:compus_flow_app/src/features/student/presentation/models/lost_found_item_model.dart'
    hide LostFoundItem;
import 'package:flutter/material.dart';
import 'package:compus_flow_app/src/features/faculty/presentation/widgets/faculty_ui.dart';

final _reports = <LostFoundItem>[
  LostFoundItem(
    title: 'Lab access keys',
    category: 'Keys',
    type: ItemType.lost,
    icon: Icons.key_rounded,
    location: 'Lab 2',
    time: 'Demo report',
    name: 'Faculty desk',
    phone: 'Department office',
    dept: 'AIML',
    description: 'Missing lab key set',
    keptAt: 'Last seen in Lab 2',
  ),
  LostFoundItem(
    title: 'Faculty ID card',
    category: 'ID cards',
    type: ItemType.found,
    icon: Icons.badge_rounded,
    location: 'Seminar hall',
    time: 'Demo report',
    name: 'Security desk',
    phone: 'Campus security',
    dept: 'AIML',
    description: 'Staff ID handed to security',
    keptAt: 'Security desk',
  ),
];

class LostFoundHubScreen extends StatefulWidget {
  const LostFoundHubScreen({super.key});
  @override
  State<LostFoundHubScreen> createState() => _LostFoundHubScreenState();
}

class _LostFoundHubScreenState extends State<LostFoundHubScreen> {
  String filter = 'All';
  Future<void> report(ItemType type) async {
    final v = await facultyForm(
      context,
      type == ItemType.lost
          ? 'Report missing property'
          : 'Record found property',
      ['Title', 'Category', 'Location', 'Description', 'Custody / last seen'],
    );
    if (!mounted || v == null) return;
    setState(
      () => _reports.insert(
        0,
        LostFoundItem(
          title: v[0],
          category: v[1],
          type: type,
          icon: Icons.inventory_2_rounded,
          location: v[2],
          time: DateTime.now().toLocal().toString(),
          name: 'Faculty desk',
          phone: 'Department office',
          dept: 'AIML',
          description: v[3],
          keptAt: v[4],
        ),
      ),
    );
  }

  Future<void> detail(LostFoundItem r) async {
    final v = await facultyForm(
      context,
      'Update custody: ${r.title}',
      ['Custody / location', 'Handover or verification note'],
      initial: [r.keptAt, ''],
    );
    if (!mounted || v == null) return;
    setState(() {
      r.keptAt = '${v[0]} • ${v[1]}';
      r.status = 'Under review';
    });
  }

  @override
  Widget build(BuildContext context) => FacultyPage(
    title: 'Lost & found desk',
    subtitle: 'Report campus property and record verified handovers',
    children: [
      AppCard(
        child: Wrap(
          spacing: 12,
          runSpacing: 8,
          children: [
            FilledButton(
              onPressed: () => report(ItemType.lost),
              child: const Text('Report missing'),
            ),
            OutlinedButton(
              onPressed: () => report(ItemType.found),
              child: const Text('Record found'),
            ),
          ],
        ),
      ),
      Wrap(
        spacing: 8,
        children: [
          for (final f in ['All', 'Lost', 'Found', 'Returned'])
            ChoiceChip(
              label: Text(f),
              selected: filter == f,
              onSelected: (_) => setState(() => filter = f),
            ),
        ],
      ),
      for (final r in _reports.where(
        (r) =>
            filter == 'All' ||
            (filter == 'Lost' && r.type == ItemType.lost) ||
            (filter == 'Found' && r.type == ItemType.found) ||
            (filter == 'Returned' && r.status == 'Returned'),
      ))
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                r.title,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
              Text('${r.type.name} • ${r.location}'),
              Text(r.description),
              Text('Custody: ${r.keptAt}'),
              StatusChip(r.status, AppColors.accent, AppColors.accentSoft),
              if (r.status != 'Returned')
                Wrap(
                  spacing: 8,
                  children: [
                    TextButton(
                      onPressed: () => detail(r),
                      child: const Text('Update custody'),
                    ),
                    TextButton(
                      onPressed: () async {
                        final v = await facultyForm(
                          context,
                          'Confirm verified handover',
                          ['Verification / receipt reference'],
                        );
                        if (mounted && v != null)
                          setState(() {
                            r.status = 'Returned';
                            r.keptAt = 'Handover recorded: ${v.first}';
                          });
                      },
                      child: const Text('Record return'),
                    ),
                  ],
                ),
            ],
          ),
        ),
    ],
  );
}

class LostFoundScreen extends LostFoundHubScreen {
  const LostFoundScreen({super.key});
}
