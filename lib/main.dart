import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'screens/focus_screen.dart';
import 'screens/goals_screen.dart';
import 'screens/home_screen.dart';
import 'screens/journal_screen.dart';
import 'screens/profile_screen.dart';
import 'services/storage_service.dart';

/// Uygulama giriş noktası.
/// SharedPreferences başlatılır ve LifeLevel uygulaması çalıştırılır.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Türkçe tarih formatı için locale verisi yüklenir
  await initializeDateFormatting('tr', null);

  final storage = StorageService();
  await storage.init();

  runApp(LifeLevelApp(storage: storage));
}

/// Ana uygulama widget'ı - tema ve navigasyon yönetimi.
class LifeLevelApp extends StatefulWidget {
  final StorageService storage;

  const LifeLevelApp({super.key, required this.storage});

  @override
  State<LifeLevelApp> createState() => _LifeLevelAppState();
}

class _LifeLevelAppState extends State<LifeLevelApp> {
  late bool _isDarkMode;

  @override
  void initState() {
    super.initState();
    _isDarkMode = widget.storage.isDarkMode();
  }

  /// Tema değiştiğinde çağrılır ve SharedPreferences'a kaydedilir.
  void _toggleTheme(bool value) {
    setState(() => _isDarkMode = value);
  }

  /// Veri değişince tüm ekranları yeniden çizer (XP, rozetler vb.)
  void _refreshApp() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    // Soft renkler ile Material 3 tema
    const seedColor = Color(0xFF6B9BD1);

    return MaterialApp(
      title: 'LifeLevel',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.light,
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.dark,
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: MainScreen(
        storage: widget.storage,
        isDarkMode: _isDarkMode,
        onThemeChanged: _toggleTheme,
        onDataChanged: _refreshApp,
      ),
    );
  }
}

/// Alt navigasyon çubuğu ile 5 ana ekranı yöneten widget.
class MainScreen extends StatefulWidget {
  final StorageService storage;
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;
  final VoidCallback onDataChanged;

  const MainScreen({
    super.key,
    required this.storage,
    required this.isDarkMode,
    required this.onThemeChanged,
    required this.onDataChanged,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  /// Sayfa geçişlerinde animasyon süresi
  static const Duration _animationDuration = Duration(milliseconds: 300);

  @override
  Widget build(BuildContext context) {
    // 5 ekran - Bottom Navigation ile erişilir
    final screens = [
      HomeScreen(
        storage: widget.storage,
        onDataChanged: widget.onDataChanged,
      ),
      GoalsScreen(storage: widget.storage),
      const FocusScreen(),
      JournalScreen(storage: widget.storage),
      ProfileScreen(
        storage: widget.storage,
        isDarkMode: widget.isDarkMode,
        onThemeChanged: widget.onThemeChanged,
      ),
    ];

    final titles = ['Ana Sayfa', 'Hedefler', 'Odak', 'Günlük', 'Profil'];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          titles[_currentIndex],
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: AnimatedSwitcher(
        duration: _animationDuration,
        switchInCurve: Curves.easeInOut,
        switchOutCurve: Curves.easeInOut,
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.03, 0),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          );
        },
        child: KeyedSubtree(
          key: ValueKey<int>(_currentIndex),
          child: screens[_currentIndex],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Ana Sayfa',
          ),
          NavigationDestination(
            icon: Icon(Icons.flag_outlined),
            selectedIcon: Icon(Icons.flag),
            label: 'Hedefler',
          ),
          NavigationDestination(
            icon: Icon(Icons.timer_outlined),
            selectedIcon: Icon(Icons.timer),
            label: 'Odak',
          ),
          NavigationDestination(
            icon: Icon(Icons.book_outlined),
            selectedIcon: Icon(Icons.book),
            label: 'Günlük',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
