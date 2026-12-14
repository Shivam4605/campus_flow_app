import 'package:compus_flow_app/src/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:compus_flow_app/src/features/faculty/presentation/widgets/faculty_ui.dart';
import 'package:compus_flow_app/src/features/faculty/presentation/state/faculty_store.dart';

class ComplaintsScreen extends StatefulWidget {
  const ComplaintsScreen({super.key});
  @override
  State<ComplaintsScreen> createState() => _ComplaintsScreenState();
}

class _ComplaintsScreenState extends State<ComplaintsScreen> {
  final store = FacultyStore.instance;
  String filter = 'All';
  final groups = const <String>[
    "Infrastructure",
    "Academic scheduling",
    "Payroll / reimbursement",
    "IT support",
    "Administration",
  ];
  final statuses = const <String>["Open", "In progress", "Resolved"];
  Future<void> create() async {
    final values = await facultyForm(context, "Raise complaint", [
      'Title',
      'Description',
      'Category / audience',
    ]);
    if (!mounted || values == null) return;
    store.complaints.insert(
      0,
      FacultyRecord(values[0], values[1], values[2], statuses.first),
    );
    store.refresh();
  }

  Future<void> detail(FacultyRecord r) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(r.title, style: Theme.of(ctx).textTheme.headlineSmall),
              const SizedBox(height: 12),
              Text(r.description),
              Text(r.group),
              Text('Status: ${r.status}'),
              if (r.note.isNotEmpty) Text('Note: ${r.note}'),
              const SizedBox(height: 16),
              if (!r.mine) ...[
                for (final status in ['In progress', 'Resolved'])
                  FilledButton(
                    onPressed: () {
                      r.status = status;
                      store.refresh();
                      Navigator.pop(ctx);
                    },
                    child: Text(status),
                  ),
                TextButton(
                  onPressed: () async {
                    final v = await facultyForm(ctx, 'Case update', [
                      'Description',
                    ]);
                    if (v != null) {
                      r.note = v.first;
                      store.refresh();
                      if (ctx.mounted) Navigator.pop(ctx);
                    }
                  },
                  child: const Text('Add resolution note'),
                ),
              ] else if (r.status != 'Resolved')
                TextButton(
                  onPressed: () async {
                    final v = await facultyForm(ctx, 'Follow-up', [
                      'Description',
                    ]);
                    if (v != null) {
                      r.note = v.first;
                      store.refresh();
                      if (ctx.mounted) Navigator.pop(ctx);
                    }
                  },
                  child: const Text('Add follow-up'),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: store,
    builder: (context, _) {
      final records = store.complaints;
      final visible = records.where(
        (r) =>
            filter == 'All' ||
            (filter == 'Mine' && r.mine) ||
            (filter == 'Assigned / received' && !r.mine) ||
            r.status == filter,
      );
      return FacultyPage(
        title: "Faculty complaints",
        subtitle: "Report staff issues and handle assigned cases",
        action: IconButton(
          onPressed: create,
          icon: const Icon(Icons.add_circle_rounded, color: AppColors.accent),
        ),
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${records.length} total records',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final s in statuses)
                      StatusChip(
                        '${records.where((r) => r.status == s).length} $s',
                        AppColors.accent,
                        AppColors.accentSoft,
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: create,
                  icon: const Icon(Icons.add),
                  label: const Text("Raise complaint"),
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final f in [
                'All',
                'Mine',
                'Assigned / received',
                ...statuses,
              ])
                ChoiceChip(
                  label: Text(f),
                  selected: filter == f,
                  onSelected: (_) => setState(() => filter = f),
                ),
            ],
          ),
          if (visible.isEmpty)
            const AppCard(child: Text('No matching records')),
          for (final r in visible)
            WorkTile(
              title: r.title,
              subtitle:
                  '${r.group} • ${r.mine ? 'My record' : 'Assigned / received'}',
              icon: Icons.report_problem_rounded,
              status: r.status,
              onTap: () => detail(r),
            ),
        ],
      );
    },
  );
}
