import 'package:compus_flow_app/src/core/constants/app_colors.dart';
import 'package:compus_flow_app/src/features/student/presentation/screens/events_management_screen/event_screen.dart';
import 'package:compus_flow_app/src/features/student/presentation/screens/notices_screen/notices_management_screen.dart';
import 'package:flutter/material.dart';
import 'package:compus_flow_app/src/features/faculty/presentation/widgets/faculty_ui.dart';
import 'package:compus_flow_app/src/features/faculty/presentation/state/faculty_store.dart';
import 'package:compus_flow_app/src/features/faculty/presentation/screens/complaint_register_screen/complaint_register_screen.dart';

import 'package:compus_flow_app/src/features/faculty/presentation/screens/loss_found_screen/loss_found_screen.dart';

class FacultyHomeScreen extends StatelessWidget {
  const FacultyHomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final s = FacultyStore.instance;
    void open(Widget w) =>
        Navigator.push(context, MaterialPageRoute(builder: (_) => w));
    return AnimatedBuilder(
      animation: s,
      builder: (context, _) => FacultyPage(
        title: 'Faculty dashboard',
        subtitle: 'AIML department • Demo workspace',
        children: [
          AppCard(
            color: AppColors.accentSoft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Teaching workload',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  '${s.duties.where((r) => r.status == 'Completed').length} of ${s.duties.length} duties completed',
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value:
                      s.duties.where((r) => r.status == 'Completed').length /
                      s.duties.length,
                ),
              ],
            ),
          ),
          const SectionHeader('Faculty operations'),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            childAspectRatio: 1.35,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: [
              for (final entry in <(String, IconData, Widget)>[
                (
                  'Complaints',
                  Icons.report_problem_rounded,
                  const ComplaintsScreen(),
                ),
                ('Notices', Icons.campaign_rounded, const NoticesScreen()),
                ('Events', Icons.event_rounded, const EventsScreen()),
                (
                  'Lost & found',
                  Icons.search_rounded,
                  const LostFoundHubScreen(),
                ),
              ])
                AppCard(
                  onTap: () => open(entry.$3),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconTile(
                        entry.$2,
                        AppColors.accent,
                        AppColors.accentSoft,
                      ),
                      const SizedBox(height: 8),
                      Text(entry.$1, textAlign: TextAlign.center),
                    ],
                  ),
                ),
            ],
          ),
          const SectionHeader('Teaching schedule'),
          for (final r in s.duties)
            WorkTile(
              title: r.title,
              subtitle: '${r.description} • ${r.group}',
              icon: Icons.school_rounded,
              status: r.status,
              onTap: () async {
                final result = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(r.title),
                    content: Text(r.description),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: const Text('Cancel'),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        child: Text(
                          r.status == 'Completed'
                              ? 'Reopen duty'
                              : 'Mark completed',
                        ),
                      ),
                    ],
                  ),
                );
                if (result == true) {
                  r.status = r.status == 'Completed' ? 'Pending' : 'Completed';
                  s.refresh();
                }
              },
            ),
          const SectionHeader('Evaluation queue'),
          for (final r in s.reviews)
            WorkTile(
              title: r.title,
              subtitle: r.group,
              icon: Icons.assignment_turned_in_rounded,
              status: r.status,
              onTap: () async {
                final v = await facultyForm(
                  context,
                  'Evaluation feedback',
                  ['Description'],
                  initial: [r.note],
                );
                if (v != null) {
                  r.note = v.first;
                  r.status = 'Reviewed';
                  s.refresh();
                }
              },
            ),
          const SectionHeader('Department workload'),
          WorkTile(
            title: 'Open complaints',
            subtitle:
                '${s.complaints.where((r) => r.status != 'Resolved').length} unresolved cases',
            icon: Icons.report_rounded,
            onTap: () => open(const ComplaintsScreen()),
          ),
          WorkTile(
            title: 'Notice drafts',
            subtitle:
                '${s.notices.where((r) => r.status == 'Draft').length} awaiting publication',
            icon: Icons.campaign_rounded,
            onTap: () => open(const NoticesScreen()),
          ),
        ],
      ),
    );
  }
}
