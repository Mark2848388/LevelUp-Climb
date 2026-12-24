import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override Widget build(BuildContext context) => Scaffold(body: ListView(padding: const EdgeInsets.fromLTRB(22, 24, 22, 30), children: [
    const Text('Профиль', style: TextStyle(fontSize: 31, fontWeight: FontWeight.w800)),
    const SizedBox(height: 22),
    Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: AppTheme.panel, borderRadius: BorderRadius.circular(22)), child: const Column(children: [
      CircleAvatar(radius: 34, backgroundColor: AppTheme.panel2, child: Icon(Icons.person, size: 34, color: AppTheme.accent)),
      SizedBox(height: 13), Text('Climber', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
      SizedBox(height: 4), Text('Твой путь начинается здесь', style: TextStyle(color: AppTheme.muted)),
    ])),
    const SizedBox(height: 22), const Text('О приложении', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
    const SizedBox(height: 10),
    _item(Icons.terrain, 'LevelUp Climb', 'Версия 1.0.0'),
    _item(Icons.phone_android, 'Хранение данных', 'Локально на этом устройстве'),
    _item(Icons.shield_outlined, 'Тренируйся разумно', 'Отдых и техника важнее количества попыток'),
    const SizedBox(height: 16),
    const Text('Это журнал тренировок, а не медицинская рекомендация. Увеличивай нагрузку постепенно, не тренируйся через боль и осваивай страховку только с квалифицированным инструктором.', style: TextStyle(color: AppTheme.muted, fontSize: 12, height: 1.55)),
  ]));
  Widget _item(IconData icon, String title, String subtitle) => Container(margin: const EdgeInsets.only(bottom: 9), padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: AppTheme.panel, borderRadius: BorderRadius.circular(16)), child: Row(children: [Icon(icon, color: AppTheme.accent), const SizedBox(width: 13), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 3), Text(subtitle, style: const TextStyle(color: AppTheme.muted, fontSize: 12))]))]));
}
