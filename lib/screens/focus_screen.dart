import 'dart:async';

import 'package:flutter/material.dart';

import '../widgets/custom_card.dart';

/// Odak Modu - Pomodoro zamanlayıcı (25 dk çalışma, 5 dk mola).
class FocusScreen extends StatefulWidget {
  const FocusScreen({super.key});

  @override
  State<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends State<FocusScreen> {
  // Pomodoro süreleri (saniye cinsinden)
  static const int workDuration = 25 * 60; // 25 dakika
  static const int breakDuration = 5 * 60; // 5 dakika

  Timer? _timer;
  int _remainingSeconds = workDuration;
  bool _isRunning = false;
  bool _isBreak = false; // true = mola, false = çalışma

  /// Kalan süreyi MM:SS formatında gösterir.
  String get _formattedTime {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  /// Zamanlayıcıyı başlatır.
  void _startTimer() {
    if (_isRunning) return;

    setState(() => _isRunning = true);

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() => _remainingSeconds--);
      } else {
        // Süre bitti - mola veya çalışma moduna geç
        _timer?.cancel();
        setState(() {
          _isRunning = false;
          _isBreak = !_isBreak;
          _remainingSeconds = _isBreak ? breakDuration : workDuration;
        });
      }
    });
  }

  /// Zamanlayıcıyı durdurur.
  void _stopTimer() {
    _timer?.cancel();
    setState(() => _isRunning = false);
  }

  /// Zamanlayıcıyı sıfırlar.
  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _isBreak = false;
      _remainingSeconds = workDuration;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = _isBreak
        ? 1 - (_remainingSeconds / breakDuration)
        : 1 - (_remainingSeconds / workDuration);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 32),
              Text(
                _isBreak ? 'Mola Zamanı' : 'Odak Modu',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _isBreak ? '5 dakika dinlen' : '25 dakika odaklan',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
              const Spacer(),

              // Büyük sayaç - dairesel ilerleme ile
              CustomCard(
                padding: const EdgeInsets.all(40),
                child: Column(
                  children: [
                    SizedBox(
                      width: 220,
                      height: 220,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 220,
                            height: 220,
                            child: CircularProgressIndicator(
                              value: progress,
                              strokeWidth: 10,
                              backgroundColor:
                                  theme.colorScheme.surface.withValues(alpha: 0.5),
                            ),
                          ),
                          Text(
                            _formattedTime,
                            style: theme.textTheme.displayMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Kontrol butonları
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildActionButton(
                    context,
                    icon: Icons.play_arrow_rounded,
                    label: 'Başlat',
                    onPressed: _isRunning ? null : _startTimer,
                    isPrimary: true,
                  ),
                  const SizedBox(width: 12),
                  _buildActionButton(
                    context,
                    icon: Icons.pause_rounded,
                    label: 'Durdur',
                    onPressed: _isRunning ? _stopTimer : null,
                  ),
                  const SizedBox(width: 12),
                  _buildActionButton(
                    context,
                    icon: Icons.refresh_rounded,
                    label: 'Sıfırla',
                    onPressed: _resetTimer,
                  ),
                ],
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback? onPressed,
    bool isPrimary = false,
  }) {
    final child = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        isPrimary
            ? FilledButton(
                onPressed: onPressed,
                style: FilledButton.styleFrom(
                  shape: const CircleBorder(),
                  padding: const EdgeInsets.all(16),
                ),
                child: Icon(icon, size: 28),
              )
            : OutlinedButton(
                onPressed: onPressed,
                style: OutlinedButton.styleFrom(
                  shape: const CircleBorder(),
                  padding: const EdgeInsets.all(16),
                ),
                child: Icon(icon, size: 28),
              ),
        const SizedBox(height: 4),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );

    return child;
  }
}
