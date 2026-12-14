import 'package:compus_flow_app/src/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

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

class FacultyPage extends StatelessWidget {
  const FacultyPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.children,
    this.action,
  });
  final String title, subtitle;
  final List<Widget> children;
  final Widget? action;
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    body: HomeBackground(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
          children: [
            Row(
              children: [
                if (Navigator.canPop(context))
                  IconButton(
                    onPressed: () => Navigator.maybePop(context),
                    icon: const Icon(Icons.arrow_back_ios_new_rounded),
                  ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                if (action != null) action!,
              ],
            ),
            const SizedBox(height: 20),
            for (int i = 0; i < children.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: FadeIn(i, children[i]),
              ),
          ],
        ),
      ),
    ),
  );
}

class WorkTile extends StatelessWidget {
  const WorkTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.status,
    this.onTap,
  });
  final String title, subtitle;
  final IconData icon;
  final String? status;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) => AppCard(
    onTap: onTap,
    child: Row(
      children: [
        IconTile(icon, AppColors.accent, AppColors.accentSoft),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                subtitle,
                style: const TextStyle(color: AppColors.textSecondary),
              ),
              if (status != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: StatusChip(
                    status!,
                    AppColors.accent,
                    AppColors.accentSoft,
                  ),
                ),
            ],
          ),
        ),
        if (onTap != null) const Icon(Icons.chevron_right_rounded),
      ],
    ),
  );
}

Future<List<String>?> facultyForm(
  BuildContext context,
  String title,
  List<String> labels, {
  List<String>? initial,
}) async {
  final controllers = List.generate(
    labels.length,
    (i) => TextEditingController(text: initial == null ? '' : initial[i]),
  );
  final key = GlobalKey<FormState>();
  try {
    return await showDialog<List<String>>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Form(
          key: key,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int i = 0; i < labels.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: TextFormField(
                      controller: controllers[i],
                      decoration: InputDecoration(labelText: labels[i]),
                      validator: (v) =>
                          v == null || v.trim().isEmpty ? 'Required' : null,
                      maxLines: labels[i] == 'Description' ? 3 : 1,
                    ),
                  ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (key.currentState!.validate())
                Navigator.pop(
                  ctx,
                  controllers.map((c) => c.text.trim()).toList(),
                );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  } finally {
    for (final c in controllers) c.dispose();
  }
}
