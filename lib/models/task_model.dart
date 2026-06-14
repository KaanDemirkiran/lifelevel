/// Görev (Task) modeli – OOP veri sınıfı.
/// Ana sayfada bugünkü işleri temsil eder.
class Task {
  final String id;
  final String title;
  final bool isCompleted;
  final DateTime createdDate;

  /// Constructor – yeni görev nesnesi oluşturur.
  Task({
    required this.id,
    required this.title,
    required this.isCompleted,
    required this.createdDate,
  });

  /// SharedPreferences'a kaydetmek için Map'e çevirir.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'isCompleted': isCompleted,
      'createdDate': createdDate.toIso8601String(),
    };
  }

  /// Map'ten Task nesnesi oluşturur.
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as String,
      title: json['title'] as String,
      isCompleted: json['isCompleted'] as bool,
      createdDate: DateTime.parse(json['createdDate'] as String),
    );
  }

  /// Görev güncellenirken yeni kopya oluşturmak için kullanılır.
  Task copyWith({
    String? id,
    String? title,
    bool? isCompleted,
    DateTime? createdDate,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      createdDate: createdDate ?? this.createdDate,
    );
  }
}
