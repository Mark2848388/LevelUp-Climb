import 'package:flutter/material.dart';
import '../models/climb_route.dart';
import '../models/climb_session.dart';
import '../services/climb_store.dart';
import '../theme/app_theme.dart';
import '../widgets/ui.dart';
import 'session_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ClimbRoute> routes = [];
  List<ClimbSession> sessions = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final r = await ClimbStore.routes();
    final s = await ClimbStore.sessions();
    if (mounted) setState(() {
      routes = r;
      sessions = s;
    });
  }

  @override
  Widget build(BuildContext context) {
    final completed = routes.where((r) => r.completed).length;
    final minutes = sessions.fold<int>(0, (a, s) => a + s.minutes);

    return RefreshIndicator(
      onRefresh: load,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('LEVELUP', style: TextStyle(letterSpacing: 3, color: AppTheme.muted, fontSize: 11, fontWeight: FontWeight.w700)),
                    SizedBox(height: 7),
                    Text('Climb.', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w800, letterSpacing: -1)),
                  ],
                ),
              ),
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(color: AppTheme.panel, borderRadius: BorderRadius.circular(15)),
                child: const Icon(Icons.landscape_rounded, color: AppTheme.accent),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF252132), Color(0xFF171820)], begin: Alignment.topLeft, end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('ТВОЙ СЛЕДУЮЩИЙ РУБЕЖ', style: TextStyle(color: Color(0xFFB7A4FF), fontSize: 10, letterSpacing: 1.6, fontWeight: FontWeight.w700)),
                const SizedBox(height: 12),
                const Text('Становись сильнее.\\nШаг за шагом.', style: TextStyle(fontSize: 25, height: 1.15, fontWeight: FontWeight.w700)),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: () async {
                    await Navigator.push(context, MaterialPageRoute(builder: (_) => const SessionScreen()));
                    load();
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Новая тренировка'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const SectionTitle('Твоя статистика'),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.55,
            children: [
              MetricCard(value: '$completed', label: 'Пройдено маршрутов', icon: Icons.flag_rounded),
              MetricCard(value: '${sessions.length}', label: 'Тренировок', icon: Icons.bolt_rounded),
              MetricCard(value: '${routes.length}', label: 'В журнале', icon: Icons.terrain_rounded),
              MetricCard(value: '${(minutes / 60).toStringAsFixed(1)} ч', label: 'На стене', icon: Icons.timer_outlined),
            ],
          ),
          const SizedBox(height: 25),
          const SectionTitle('Дисциплины'),
          const SizedBox(height: 12),
          _discipline(Icons.grain_rounded, 'Боулдеринг', 'Короткие трассы · сила и техника'),
          const SizedBox(height: 9),
          _discipline(Icons.route_rounded, 'Лазание с верёвкой', 'Выносливость · контроль темпа'),
          const SizedBox(height: 20),
          if (routes.isEmpty)
            const Text('Добавь первый маршрут — здесь появится твоя история восхождений.', style: TextStyle(color: AppTheme.muted, height: 1.5)),
        ],
      ),
    );
  }

  Widget _discipline(IconData icon, String title, String sub) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppTheme.panel, borderRadius: BorderRadius.circular(18)),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.accent),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 3),
                Text(sub, style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: AppTheme.muted),
        ],
      ),
    );
  }
}
