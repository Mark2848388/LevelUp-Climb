enum Discipline { boulder, rope }

class ClimbRoute {
  ClimbRoute({
    required this.id,
    required this.name,
    required this.discipline,
    required this.grade,
    required this.attempts,
    required this.completed,
    required this.flash,
    required this.date,
    this.color = 'Purple',
    this.notes = '',
  });

  final String id;
  final String name;
  final Discipline discipline;
  final String grade;
  final int attempts;
  final bool completed;
  final bool flash;
  final DateTime date;
  final String color;
  final String notes;

  Map<String, dynamic> toJson() => {
    'id': id, 'name': name, 'discipline': discipline.name, 'grade': grade,
    'attempts': attempts, 'completed': completed, 'flash': flash,
    'date': date.toIso8601String(), 'color': color, 'notes': notes,
  };

  factory ClimbRoute.fromJson(Map<String, dynamic> json) => ClimbRoute(
    id: json['id'] as String,
    name: json['name'] as String? ?? 'Без названия',
    discipline: Discipline.values.firstWhere(
      (e) => e.name == json['discipline'], orElse: () => Discipline.boulder),
    grade: json['grade'] as String? ?? '—',
    attempts: json['attempts'] as int? ?? 1,
    completed: json['completed'] as bool? ?? false,
    flash: json['flash'] as bool? ?? false,
    date: DateTime.tryParse(json['date'] as String? ?? '') ?? DateTime.now(),
    color: json['color'] as String? ?? 'Purple',
    notes: json['notes'] as String? ?? '',
  );
}
