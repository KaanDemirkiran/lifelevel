import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/goal_model.dart';
import '../services/storage_service.dart';
import '../widgets/custom_card.dart';

/// Hedefler Sayfası - Uzun süreli hedefleri takip eder.
class GoalsScreen extends StatefulWidget {
  final StorageService storage;

  const GoalsScreen({super.key, required this.storage});

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  List<Goal> _goals = [];

  @override
  void initState() {
    super.initState();
    _loadGoals();
  }

  Future<void> _loadGoals() async {
    final goals = await widget.storage.getGoals();
    if (mounted) {
      setState(() => _goals = goals);
    }
  }

  /// Yeni hedef ekleme dialog'u
  Future<void> _showAddGoalDialog() async {
    final titleController = TextEditingController();
    final descController = TextEditingController();

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Yeni Hedef'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Başlık',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descController,
              decoration: const InputDecoration(
                labelText: 'Açıklama',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('İptal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Ekle'),
          ),
        ],
      ),
    );

    if (result == true && titleController.text.trim().isNotEmpty) {
      final newGoal = Goal(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: titleController.text.trim(),
        description: descController.text.trim(),
        date: DateTime.now(),
        completed: false,
      );

      _goals.add(newGoal);
      await widget.storage.saveGoals(_goals);
      await _loadGoals();
    }

    titleController.dispose();
    descController.dispose();
  }

  /// Hedefi tamamlandı olarak işaretle
  Future<void> _toggleGoal(Goal goal) async {
    final index = _goals.indexWhere((g) => g.id == goal.id);
    if (index == -1) return;

    _goals[index] = goal.copyWith(completed: !goal.completed);
    await widget.storage.saveGoals(_goals);
    await _loadGoals();
  }

  /// Hedefi sil
  Future<void> _deleteGoal(Goal goal) async {
    _goals.removeWhere((g) => g.id == goal.id);
    await widget.storage.saveGoals(_goals);
    await _loadGoals();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dateFormat = DateFormat('dd MMM yyyy', 'tr');

    return Scaffold(
      body: SafeArea(
        child: _goals.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.flag_outlined,
                      size: 64,
                      color: theme.colorScheme.outline,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Henüz hedef yok',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.outline,
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: _showAddGoalDialog,
                      icon: const Icon(Icons.add),
                      label: const Text('Hedef Ekle'),
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: _goals.length,
                itemBuilder: (context, index) {
                  final goal = _goals[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: CustomCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  goal.title,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    decoration: goal.completed
                                        ? TextDecoration.lineThrough
                                        : null,
                                  ),
                                ),
                              ),
                              if (goal.completed)
                                Icon(
                                  Icons.check_circle,
                                  color: theme.colorScheme.primary,
                                ),
                            ],
                          ),
                          if (goal.description.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Text(
                              goal.description,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.7),
                              ),
                            ),
                          ],
                          const SizedBox(height: 8),
                          Text(
                            dateFormat.format(goal.date),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.outline,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton.icon(
                                onPressed: () => _toggleGoal(goal),
                                icon: Icon(
                                  goal.completed
                                      ? Icons.undo
                                      : Icons.check,
                                ),
                                label: Text(
                                  goal.completed ? 'Geri Al' : 'Tamamla',
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline),
                                color: theme.colorScheme.error,
                                onPressed: () => _deleteGoal(goal),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: _goals.isNotEmpty
          ? FloatingActionButton(
              onPressed: _showAddGoalDialog,
              child: const Icon(Icons.add),
            )
          : null,
    );
  }
}
