import 'package:flutter/material.dart';
import '../models/climb_session.dart';
import '../services/climb_store.dart';
import '../theme/app_theme.dart';

class SessionScreen extends StatefulWidget {
  const SessionScreen({super.key});
  @override State<SessionScreen> createState() => _SessionScreenState();
}
class _SessionScreenState extends State<SessionScreen> {
  final minutes = TextEditingController(text: '60');
  final routes = TextEditingController(text: '5');
  final notes = TextEditingController();
  String discipline = 'Боулдеринг';
  @override void dispose() { minutes.dispose(); routes.dispose(); notes.dispose(); super.dispose(); }
  Future<void> save() async {
    final m = int.tryParse(minutes.text) ?? 0; final r = int.tryParse(routes.text) ?? 0;
    if (m <= 0 || r < 0) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Проверь длительность и количество маршрутов'))); return; }
    final list = await ClimbStore.sessions();
    list.add(ClimbSession(id: DateTime.now().microsecondsSinceEpoch.toString(), date: DateTime.now(), minutes: m, discipline: discipline, routes: r, notes: notes.text.trim()));
    await ClimbStore.saveSessions(list);
    if (mounted) Navigator.pop(context);
  }
  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Новая тренировка')),
    body: ListView(padding: const EdgeInsets.all(22), children: [
      const Text('Запиши сессию', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800)),
      const SizedBox(height: 8), const Text('Сохраняй нагрузку и наблюдай за прогрессом.', style: TextStyle(color: AppTheme.muted)),
      const SizedBox(height: 24),
      const Text('Дисциплина'), const SizedBox(height: 9),
      SegmentedButton<String>(segments: const [ButtonSegment(value: 'Боулдеринг', label: Text('Боулдер')), ButtonSegment(value: 'Верёвка', label: Text('Верёвка'))], selected: {discipline}, onSelectionChanged: (v) => setState(() => discipline = v.first)),
      const SizedBox(height: 18), TextField(controller: minutes, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Длительность, минут')),
      const SizedBox(height: 12), TextField(controller: routes, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Маршрутов / трасс')),
      const SizedBox(height: 12), TextField(controller: notes, maxLines: 3, decoration: const InputDecoration(labelText: 'Заметки (необязательно)')),
      const SizedBox(height: 24), FilledButton(onPressed: save, child: const Text('Сохранить тренировку')),
    ]),
  );
}
