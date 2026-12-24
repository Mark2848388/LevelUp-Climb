import 'package:flutter/material.dart';
import '../models/climb_route.dart';
import '../models/climb_session.dart';
import '../services/climb_store.dart';
import '../theme/app_theme.dart';
import '../widgets/ui.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});
  @override State<ProgressScreen> createState() => _ProgressScreenState();
}
class _ProgressScreenState extends State<ProgressScreen> {
  List<ClimbRoute> routes = []; List<ClimbSession> sessions = [];
  @override void initState() { super.initState(); load(); }
  Future<void> load() async { final r = await ClimbStore.routes(); final s = await ClimbStore.sessions(); if (mounted) setState(() { routes = r; sessions = s; }); }
  @override Widget build(BuildContext context) {
    final sends = routes.where((e) => e.completed).length;
    final flashes = routes.where((e) => e.flash).length;
    final attempts = routes.fold<int>(0, (a, e) => a + e.attempts);
    final mins = sessions.fold<int>(0, (a, e) => a + e.minutes);
    return Scaffold(body: RefreshIndicator(onRefresh: load, child: ListView(padding: const EdgeInsets.fromLTRB(22, 24, 22, 30), children: [
      const Text('Прогресс', style: TextStyle(fontSize: 31, fontWeight: FontWeight.w800)),
      const SizedBox(height: 7), const Text('Цифры, за которыми стоит работа.', style: TextStyle(color: AppTheme.muted)),
      const SizedBox(height: 23),
      GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 1.5, children: [
        MetricCard(value: '$sends', label: 'Пройдено', icon: Icons.check_circle_outline),
        MetricCard(value: '$flashes', label: 'Flash', icon: Icons.bolt),
        MetricCard(value: '$attempts', label: 'Попыток', icon: Icons.repeat),
        MetricCard(value: '${(mins / 60).toStringAsFixed(1)} ч', label: 'Время на стене', icon: Icons.timer_outlined),
      ]),
      const SizedBox(height: 25), const Text('Дисциплины', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
      const SizedBox(height: 12),
      _row('Боулдеринг', routes.where((e) => e.discipline == Discipline.boulder).length),
      const SizedBox(height: 9), _row('Лазание с верёвкой', routes.where((e) => e.discipline == Discipline.rope).length),
      const SizedBox(height: 25), const Text('Последние тренировки', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
      const SizedBox(height: 10),
      if (sessions.isEmpty) const Text('Здесь появятся твои тренировки.', style: TextStyle(color: AppTheme.muted))
      else ...sessions.reversed.take(8).map((s) => ListTile(contentPadding: EdgeInsets.zero, leading: const CircleAvatar(backgroundColor: AppTheme.panel2, child: Icon(Icons.bolt, color: AppTheme.accent)), title: Text(s.discipline), subtitle: Text('${s.date.day.toString().padLeft(2, '0')}.${s.date.month.toString().padLeft(2, '0')}.${s.date.year} · ${s.routes} маршрутов'), trailing: Text('${s.minutes} мин', style: const TextStyle(color: AppTheme.muted)))),
      const SizedBox(height: 10), const Text('Грейды боулдеринга и верёвки учитываются отдельно: разные шкалы сложности нельзя напрямую сравнивать.', style: TextStyle(color: AppTheme.muted, fontSize: 12, height: 1.5)),
    ])));
  }
  Widget _row(String name, int count) => Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppTheme.panel, borderRadius: BorderRadius.circular(16)), child: Row(children: [Expanded(child: Text(name)), Text('$count маршрутов', style: const TextStyle(color: AppTheme.muted))]));
}
