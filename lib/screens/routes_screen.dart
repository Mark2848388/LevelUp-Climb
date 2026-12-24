import 'package:flutter/material.dart';
import '../models/climb_route.dart';
import '../services/climb_store.dart';
import '../theme/app_theme.dart';

class RoutesScreen extends StatefulWidget {
  const RoutesScreen({super.key});

  @override
  State<RoutesScreen> createState() => _RoutesScreenState();
}

class _RoutesScreenState extends State<RoutesScreen> {
  List<ClimbRoute> items = [];
  String filter = 'Все';

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final routes = await ClimbStore.routes();
    if (mounted) setState(() => items = routes);
  }

  Future<void> add() async {
    final name = TextEditingController();
    final grade = TextEditingController();
    Discipline discipline = Discipline.boulder;
    bool done = false;
    bool flash = false;
    int attempts = 1;

    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.panel,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) => Padding(
          padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(ctx).viewInsets.bottom + 24),
          child: ListView(
            shrinkWrap: true,
            children: [
              const Text('Новый маршрут', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
              const SizedBox(height: 18),
              TextField(controller: name, decoration: const InputDecoration(labelText: 'Название / сектор')),
              const SizedBox(height: 10),
              TextField(controller: grade, decoration: const InputDecoration(labelText: 'Грейд (например, 6A или 6b+)')),
              const SizedBox(height: 12),
              SegmentedButton<Discipline>(
                segments: const [
                  ButtonSegment(value: Discipline.boulder, label: Text('Боулдер')),
                  ButtonSegment(value: Discipline.rope, label: Text('Верёвка')),
                ],
                selected: {discipline},
                onSelectionChanged: (value) => setModal(() => discipline = value.first),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Text('Попытки'),
                  const Spacer(),
                  IconButton(
                    onPressed: () => setModal(() => attempts = (attempts - 1).clamp(1, 99)),
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  Text('$attempts'),
                  IconButton(
                    onPressed: () => setModal(() => attempts = (attempts + 1).clamp(1, 99)),
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ],
              ),
              SwitchListTile(value: done, onChanged: (v) => setModal(() => done = v), title: const Text('Пройден')),
              SwitchListTile(value: flash, onChanged: (v) => setModal(() => flash = v), title: const Text('Flash — с первой попытки')),
              const SizedBox(height: 10),
              FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Сохранить маршрут')),
            ],
          ),
        ),
      ),
    );

    if (ok == true) {
      final route = ClimbRoute(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: name.text.trim().isEmpty ? 'Без названия' : name.text.trim(),
        discipline: discipline,
        grade: grade.text.trim().isEmpty ? '—' : grade.text.trim(),
        attempts: attempts,
        completed: done,
        flash: done && flash,
        date: DateTime.now(),
      );
      await ClimbStore.saveRoutes([...items, route]);
      await load();
    }
    name.dispose();
    grade.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shown = items.where((route) {
      if (filter == 'Боулдеринг') return route.discipline == Discipline.boulder;
      if (filter == 'Верёвка') return route.discipline == Discipline.rope;
      return true;
    }).toList().reversed.toList();

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: add,
        backgroundColor: AppTheme.accent,
        foregroundColor: Colors.black,
        icon: const Icon(Icons.add),
        label: const Text('Маршрут'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(22, 24, 22, 100),
        children: [
          const Text('Маршруты', style: TextStyle(fontSize: 31, fontWeight: FontWeight.w800)),
          const SizedBox(height: 7),
          const Text('Твой личный журнал восхождений', style: TextStyle(color: AppTheme.muted)),
          const SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['Все', 'Боулдеринг', 'Верёвка'].map((value) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(value),
                    selected: filter == value,
                    onSelected: (_) => setState(() => filter = value),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 14),
          if (shown.isEmpty)
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(color: AppTheme.panel, borderRadius: BorderRadius.circular(20)),
              child: const Column(
                children: [
                  Icon(Icons.terrain, size: 35, color: AppTheme.accent),
                  SizedBox(height: 10),
                  Text('Пока нет маршрутов', style: TextStyle(fontWeight: FontWeight.w700)),
                  SizedBox(height: 5),
                  Text('Добавь трассу, чтобы отслеживать попытки и прогресс.', textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted)),
                ],
              ),
            )
          else
            ...shown.map((route) => Dismissible(
              key: ValueKey(route.id),
              onDismissed: (_) async {
                items.removeWhere((item) => item.id == route.id);
                await ClimbStore.saveRoutes(items);
                if (mounted) setState(() {});
              },
              background: Container(
                color: Colors.red.shade900,
                margin: const EdgeInsets.only(bottom: 9),
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                child: const Icon(Icons.delete_outline),
              ),
              child: Container(
                margin: const EdgeInsets.only(bottom: 9),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppTheme.panel, borderRadius: BorderRadius.circular(18)),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(color: AppTheme.accent.withValues(alpha: .14), borderRadius: BorderRadius.circular(13)),
                      child: Icon(route.discipline == Discipline.boulder ? Icons.grain : Icons.route, color: AppTheme.accent),
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(route.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                          const SizedBox(height: 4),
                          Text('${route.discipline == Discipline.boulder ? 'Боулдеринг' : 'Верёвка'} · ${route.attempts} попыт. · ${route.grade}', style: const TextStyle(color: AppTheme.muted, fontSize: 12)),
                        ],
                      ),
                    ),
                    if (route.completed) const Icon(Icons.check_circle, color: AppTheme.accent),
                    if (route.flash) const Padding(padding: EdgeInsets.only(left: 7), child: Icon(Icons.bolt, color: Colors.amber)),
                  ],
                ),
              ),
            )),
        ],
      ),
    );
  }
}
