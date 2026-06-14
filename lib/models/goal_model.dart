/// Hedef (Goal) modeli – OOP veri sınıfı.
/// Uzun süreli hedefleri temsil eder.
class Goal {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final bool completed;

  /// Constructor – yeni hedef nesnesi oluşturur.
  Goal({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.completed,
  });

  /// JSON'a dönüştürür (SharedPreferences kaydı için).
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date.toIso8601String(),
      'completed': completed,
    };
  }

  /// JSON'dan Goal nesnesi oluşturur.
  factory Goal.fromJson(Map<String, dynamic> json) {
    return Goal(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      date: DateTime.parse(json['date'] as String),
      completed: json['completed'] as bool,
    );
  }

  Goal copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? date,
    bool? completed,
  }) {
    return Goal(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      date: date ?? this.date,
      completed: completed ?? this.completed,
    );
  }
}
