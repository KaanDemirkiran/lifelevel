import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/goal_model.dart';
import '../models/journal_model.dart';
import '../models/task_model.dart';

/// Tüm verileri SharedPreferences ile telefona kaydeden servis sınıfı.
/// OOP: Veri erişim katmanını ekranlardan ayırır.
/// Try-catch: Okuma/yazma hatalarında uygulama çökmez.
class StorageService {
  static const String _tasksKey = 'tasks';
  static const String _goalsKey = 'goals';
  static const String _journalsKey = 'journals';
  static const String _totalXpKey = 'total_xp';
  static const String _completedTasksKey = 'completed_tasks_count';
  static const String _darkModeKey = 'dark_mode';
  static const String _usernameKey = 'username';

  static const String defaultUsername = 'Öğrenci';
  static const int xpPerTask = 10;
  static const int xpPerLevel = 100;

  SharedPreferences? _prefs;

  /// Uygulama açılırken bir kez çağrılmalıdır.
  Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
    } catch (e) {
      debugPrint('StorageService init hatasi: $e');
    }
  }

  SharedPreferences get _storage {
    if (_prefs == null) {
      throw StateError('StorageService henuz baslatilmadi. init() cagirin.');
    }
    return _prefs!;
  }

  // ---------- JSON yardımcı metotları ----------

  /// JSON string'i model listesine çevirir. Hata olursa boş liste döner.
  List<T> _readList<T>(
    String key,
    T Function(Map<String, dynamic> json) fromJson,
  ) {
    try {
      final jsonString = _storage.getString(key);
      if (jsonString == null) return [];

      final list = jsonDecode(jsonString) as List<dynamic>;
      return list
          .map((item) => fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      debugPrint('StorageService okuma hatasi ($key): $e');
      return [];
    }
  }

  /// Model listesini JSON string olarak kaydeder.
  Future<void> _saveList<T>(
    String key,
    List<T> items,
    Map<String, dynamic> Function(T item) toJson,
  ) async {
    try {
      final jsonString = jsonEncode(items.map(toJson).toList());
      await _storage.setString(key, jsonString);
    } catch (e) {
      debugPrint('StorageService kaydetme hatasi ($key): $e');
    }
  }

  /// int değer kaydeder.
  Future<void> _saveInt(String key, int value) async {
    try {
      await _storage.setInt(key, value);
    } catch (e) {
      debugPrint('StorageService kaydetme hatasi ($key): $e');
    }
  }

  /// bool değer kaydeder.
  Future<void> _saveBool(String key, bool value) async {
    try {
      await _storage.setBool(key, value);
    } catch (e) {
      debugPrint('StorageService kaydetme hatasi ($key): $e');
    }
  }

  /// String değer kaydeder.
  Future<void> _saveString(String key, String value) async {
    try {
      await _storage.setString(key, value);
    } catch (e) {
      debugPrint('StorageService kaydetme hatasi ($key): $e');
    }
  }

  // ---------- Görevler ----------

  Future<List<Task>> getTasks() async {
    return _readList(_tasksKey, Task.fromJson);
  }

  Future<void> saveTasks(List<Task> tasks) async {
    await _saveList(_tasksKey, tasks, (task) => task.toJson());
  }

  /// Bugün oluşturulan görevleri filtreler.
  Future<List<Task>> getTodayTasks() async {
    try {
      final tasks = await getTasks();
      final now = DateTime.now();
      return tasks.where((task) {
        return task.createdDate.year == now.year &&
            task.createdDate.month == now.month &&
            task.createdDate.day == now.day;
      }).toList();
    } catch (e) {
      debugPrint('StorageService bugunku gorev hatasi: $e');
      return [];
    }
  }

  // ---------- Hedefler ----------

  Future<List<Goal>> getGoals() async {
    return _readList(_goalsKey, Goal.fromJson);
  }

  Future<void> saveGoals(List<Goal> goals) async {
    await _saveList(_goalsKey, goals, (goal) => goal.toJson());
  }

  // ---------- Günlük ----------

  Future<List<Journal>> getJournals() async {
    return _readList(_journalsKey, Journal.fromJson);
  }

  Future<void> saveJournals(List<Journal> journals) async {
    await _saveList(_journalsKey, journals, (journal) => journal.toJson());
  }

  // ---------- XP ve Level ----------

  int getTotalXp() {
    try {
      return _storage.getInt(_totalXpKey) ?? 0;
    } catch (e) {
      debugPrint('StorageService XP okuma hatasi: $e');
      return 0;
    }
  }

  int getLevel() => (getTotalXp() ~/ xpPerLevel) + 1;

  double getXpProgress() => (getTotalXp() % xpPerLevel) / xpPerLevel;

  int getCurrentLevelXp() => getTotalXp() % xpPerLevel;

  Future<void> addXp(int amount) async {
    await _saveInt(_totalXpKey, getTotalXp() + amount);
  }

  int getCompletedTasksCount() {
    try {
      return _storage.getInt(_completedTasksKey) ?? 0;
    } catch (e) {
      debugPrint('StorageService gorev sayisi okuma hatasi: $e');
      return 0;
    }
  }

  Future<void> incrementCompletedTasks() async {
    await _saveInt(_completedTasksKey, getCompletedTasksCount() + 1);
  }

  // ---------- Tema ----------

  bool isDarkMode() {
    try {
      return _storage.getBool(_darkModeKey) ?? false;
    } catch (e) {
      debugPrint('StorageService tema okuma hatasi: $e');
      return false;
    }
  }

  Future<void> setDarkMode(bool value) async {
    await _saveBool(_darkModeKey, value);
  }

  // ---------- Kullanıcı ----------

  String getUsername() {
    try {
      return _storage.getString(_usernameKey) ?? defaultUsername;
    } catch (e) {
      debugPrint('StorageService kullanici okuma hatasi: $e');
      return defaultUsername;
    }
  }

  Future<void> setUsername(String name) async {
    await _saveString(_usernameKey, name.trim());
  }
}
