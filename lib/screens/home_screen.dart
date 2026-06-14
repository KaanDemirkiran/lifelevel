import 'package:flutter/material.dart';

import '../models/task_model.dart';
import '../services/storage_service.dart';
import '../widgets/custom_card.dart';

/// Ana Sayfa - Bugünkü görevleri yönetir ve XP/Level gösterir.
class HomeScreen extends StatefulWidget {
  final StorageService storage;
  final VoidCallback onDataChanged;

  const HomeScreen({
    super.key,
    required this.storage,
    required this.onDataChanged,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> _todayTasks = [];
  final TextEditingController _taskController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  /// Bugünkü görevleri SharedPreferences'tan yükler.
  Future<void> _loadTasks() async {
    final tasks = await widget.storage.getTodayTasks();
    if (mounted) {
      setState(() => _todayTasks = tasks);
    }
  }

  /// Yeni görev ekler.
  Future<void> _addTask() async {
    final title = _taskController.text.trim();
    if (title.isEmpty) return;

    final allTasks = await widget.storage.getTasks();
    final newTask = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      isCompleted: false,
      createdDate: DateTime.now(),
    );

    allTasks.add(newTask);
    await widget.storage.saveTasks(allTasks);
    _taskController.clear();
    await _loadTasks();
    widget.onDataChanged();
  }

  /// Görevi tamamlar veya tamamlanmamış yapar. Tamamlanınca +10 XP verilir.
  Future<void> _toggleTask(Task task) async {
    final allTasks = await widget.storage.getTasks();
    final index = allTasks.indexWhere((t) => t.id == task.id);
    if (index == -1) return;

    final wasCompleted = allTasks[index].isCompleted;
    allTasks[index] = allTasks[index].copyWith(isCompleted: !wasCompleted);
    await widget.storage.saveTasks(allTasks);

    // Sadece tamamlanırken XP ver (geri alınınca XP düşürme - basit tutuyoruz)
    if (!wasCompleted && !task.isCompleted) {
      await widget.storage.addXp(StorageService.xpPerTask);
      await widget.storage.incrementCompletedTasks();
    }

    await _loadTasks();
    widget.onDataChanged();
  }

  /// Görevi siler.
  Future<void> _deleteTask(Task task) async {
    final allTasks = await widget.storage.getTasks();
    allTasks.removeWhere((t) => t.id == task.id);
    await widget.storage.saveTasks(allTasks);
    await _loadTasks();
    widget.onDataChanged();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final level = widget.storage.getLevel();
    final xpProgress = widget.storage.getXpProgress();
    final currentXp = widget.storage.getCurrentLevelXp();
    final completedCount =
        _todayTasks.where((task) => task.isCompleted).length;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.all(20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Karşılama metni
                  Text(
                    'Merhaba ${widget.storage.getUsername()}',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Bugünkü hedeflerinizi yapın ve XP kazanın!',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Level ve XP kartı
                  CustomCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Level $level',
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Icon(
                              Icons.star_rounded,
                              color: theme.colorScheme.primary,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // XP ilerleme çubuğu
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: xpProgress,
                            minHeight: 10,
                            backgroundColor: theme.colorScheme.surface,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '$currentXp / ${StorageService.xpPerLevel} XP',
                          style: theme.textTheme.bodySmall,
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(
                              Icons.check_circle_outline,
                              size: 18,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Tamamlanan: $completedCount görev',
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Görev ekleme alanı
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _taskController,
                          decoration: InputDecoration(
                            hintText: 'Yeni görev ekle...',
                            filled: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          onSubmitted: (_) => _addTask(),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: _addTask,
                        style: FilledButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.all(16),
                        ),
                        child: const Icon(Icons.add),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Görev listesi başlığı
                  Text(
                    'Görevler',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                ]),
              ),
            ),

            // Görev listesi
            if (_todayTasks.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.task_alt,
                        size: 64,
                        color: theme.colorScheme.outline,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Henüz görev yok',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final task = _todayTasks[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: CustomCard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          child: Row(
                            children: [
                              Checkbox(
                                value: task.isCompleted,
                                onChanged: (_) => _toggleTask(task),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  task.title,
                                  style: TextStyle(
                                    decoration: task.isCompleted
                                        ? TextDecoration.lineThrough
                                        : null,
                                    color: task.isCompleted
                                        ? theme.colorScheme.outline
                                        : null,
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline),
                                color: theme.colorScheme.error,
                                onPressed: () => _deleteTask(task),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    childCount: _todayTasks.length,
                  ),
                ),
              ),
            const SliverPadding(padding: EdgeInsets.only(bottom: 20)),
          ],
        ),
      ),
    );
  }
}
