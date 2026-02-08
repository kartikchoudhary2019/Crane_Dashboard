import 'package:flutter/material.dart';
import 'database_init.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'services/auth_service.dart';
import 'services/theme_service.dart';

void main() {
  initDatabase();
  runApp(const CraneApp());
}

class CraneApp extends StatefulWidget {
  const CraneApp({Key? key}) : super(key: key);

  @override
  State<CraneApp> createState() => _CraneAppState();
}

class _CraneAppState extends State<CraneApp> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final mode = await ThemeService.getThemeMode();
    if (mounted) setState(() => _themeMode = mode);
  }

  void _setThemeMode(ThemeMode mode) {
    setState(() => _themeMode = mode);
    ThemeService.setThemeMode(mode);
  }

  static ThemeData get _darkTheme => ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        cardColor: const Color(0xFF1E293B),
        colorScheme: ColorScheme.fromSeed(
          brightness: Brightness.dark,
          seedColor: Colors.blue,
          surface: const Color(0xFF1E293B),
        ),
      );

  static ThemeData get _lightTheme => ThemeData.light().copyWith(
        scaffoldBackgroundColor: const Color(0xFFF1F5F9),
        cardColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          brightness: Brightness.light,
          seedColor: Colors.blue,
          surface: Colors.white,
        ),
      );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _lightTheme,
      darkTheme: _darkTheme,
      themeMode: _themeMode,
      home: _AppHome(themeMode: _themeMode, onThemeChanged: _setThemeMode),
    );
  }
}

class _AppHome extends StatelessWidget {
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeChanged;

  const _AppHome({
    required this.themeMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: AuthService.isLoggedIn(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return snapshot.data == true
            ? DashboardScreen(
                themeMode: themeMode,
                onThemeChanged: onThemeChanged,
              )
            : LoginScreen(
                themeMode: themeMode,
                onThemeChanged: onThemeChanged,
              );
      },
    );
  }
}
print('helloworld')