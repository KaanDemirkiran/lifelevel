/// Günlük (Journal) modeli – OOP veri sınıfı.
/// Kullanıcının günlük yazılarını temsil eder.
class Journal {
  final String id;
  final String text;
  final DateTime date;

  /// Constructor – yeni günlük nesnesi oluşturur.
  Journal({
    required this.id,
    required this.text,
    required this.date,
  });

  /// JSON'a dönüştürür (SharedPreferences kaydı için).
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'date': date.toIso8601String(),
    };
  }

  /// JSON'dan Journal nesnesi oluşturur.
  factory Journal.fromJson(Map<String, dynamic> json) {
    return Journal(
      id: json['id'] as String,
      text: json['text'] as String,
      date: DateTime.parse(json['date'] as String),
    );
  }
}
