import 'package:flutter/material.dart';

import '../services/storage_service.dart';
import '../widgets/custom_card.dart';

/// Profil Sayfası - Kullanıcı bilgileri, istatistikler ve rozetler.
class ProfileScreen extends StatefulWidget {
  final StorageService storage;
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const ProfileScreen({
    super.key,
    required this.storage,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  /// Rozet kazanıldı mı kontrol eder.
  bool _hasBadge(String badgeId) {
    final completedTasks = widget.storage.getCompletedTasksCount();
    final totalXp = widget.storage.getTotalXp();

    switch (badgeId) {
      case 'first_task':
        return completedTasks >= 1;
      case 'seven_tasks':
        return completedTasks >= 7;
      case 'hundred_xp':
        return totalXp >= 100;
      default:
        return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final level = widget.storage.getLevel();
    final totalXp = widget.storage.getTotalXp();
    final completedTasks = widget.storage.getCompletedTasksCount();

    // Rozet tanımları (Material Icons - iOS simülatörde emoji bozulmasın diye)
    final badges = [
      {
        'id': 'first_task',
        'icon': Icons.emoji_events,
        'title': 'İlk görev',
      },
      {
        'id': 'seven_tasks',
        'icon': Icons.local_fire_department,
        'title': '7 görev',
      },
      {
        'id': 'hundred_xp',
        'icon': Icons.star,
        'title': '100 XP',
      },
    ];

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Profil başlığı
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 48,
                    backgroundColor: theme.colorScheme.primaryContainer,
                    child: Icon(
                      Icons.person,
                      size: 48,
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.storage.getUsername(),
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // İstatistikler
            Text(
              'İstatistikler',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    icon: Icons.star_rounded,
                    label: 'Level',
                    value: '$level',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    icon: Icons.bolt_rounded,
                    label: 'Toplam XP',
                    value: '$totalXp',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _StatCard(
              icon: Icons.check_circle_outline,
              label: 'Tamamlanan Görev',
              value: '$completedTasks',
              fullWidth: true,
            ),
            const SizedBox(height: 32),

            // Başarı rozetleri
            Text(
              'Başarılar',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            ...badges.map((badge) {
              final badgeId = badge['id'] as String;
              final badgeTitle = badge['title'] as String;
              final badgeIcon = badge['icon'] as IconData;
              final isActive = _hasBadge(badgeId);
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: CustomCard(
                  child: Row(
                    children: [
                      Icon(
                        badgeIcon,
                        size: 32,
                        color: isActive
                            ? theme.colorScheme.primary
                            : theme.colorScheme.outline,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          badgeTitle,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: isActive
                                ? null
                                : theme.colorScheme.outline,
                          ),
                        ),
                      ),
                      Icon(
                        isActive ? Icons.check_circle : Icons.lock_outline,
                        color: isActive
                            ? theme.colorScheme.primary
                            : theme.colorScheme.outline,
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 32),

            // Tema ayarı
            CustomCard(
              child: Row(
                children: [
                  Icon(
                    widget.isDarkMode
                        ? Icons.dark_mode
                        : Icons.light_mode,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Karanlık Mod',
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  Switch(
                    value: widget.isDarkMode,
                    onChanged: (value) async {
                      await widget.storage.setDarkMode(value);
                      widget.onThemeChanged(value);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// İstatistik kartı widget'ı
class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool fullWidth;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CustomCard(
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.primary, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
                Text(
                  value,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
