import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key, this.trailing});
  final String title;
  final Widget? trailing;
  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)), if (trailing != null) trailing!],
  );
}

class MetricCard extends StatelessWidget {
  const MetricCard({super.key, required this.value, required this.label, this.icon});
  final String value, label;
  final IconData? icon;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(color: AppTheme.panel, borderRadius: BorderRadius.circular(20)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (icon != null) Icon(icon, color: AppTheme.accent, size: 19),
      const SizedBox(height: 12),
      Text(value, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w800)),
      const SizedBox(height: 3),
      Text(label, style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
    ]),
  );
}
