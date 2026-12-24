class ClimbSession {
  ClimbSession({required this.id, required this.date, required this.minutes,
    required this.discipline, required this.routes, this.notes = ''});

  final String id;
  final DateTime date;
  final int minutes;
  final String discipline;
  final int routes;
  final String notes;

  Map<String, dynamic> toJson() => {
    'id': id, 'date': date.toIso8601String(), 'minutes': minutes,
    'discipline': discipline, 'routes': routes, 'notes': notes,
  };

  factory ClimbSession.fromJson(Map<String, dynamic> j) => ClimbSession(
    id: j['id'] as String,
    date: DateTime.tryParse(j['date'] as String? ?? '') ?? DateTime.now(),
    minutes: j['minutes'] as int? ?? 0,
    discipline: j['discipline'] as String? ?? 'Боулдеринг',
    routes: j['routes'] as int? ?? 0,
    notes: j['notes'] as String? ?? '',
  );
}
