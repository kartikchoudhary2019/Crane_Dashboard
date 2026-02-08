import 'package:flutter/material.dart';
import '../models/crane.dart';
import '../services/mock_crane_service.dart';
import '../services/auth_service.dart';
import '../widgets/crane_card.dart';
import '../widgets/theme_mode_selector.dart';
import 'login_screen.dart';
import 'crane_detail_screen.dart';

class DashboardScreen extends StatefulWidget {
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeChanged;

  const DashboardScreen({
    Key? key,
    required this.themeMode,
    required this.onThemeChanged,
  }) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<Crane> cranes = [];

  @override
  void initState() {
    super.initState();
    cranes = MockCraneService.getCranes();
    Future.delayed(Duration.zero, updateLoop);
  }

  void updateLoop() async {
    while (mounted) {
      await Future.delayed(const Duration(seconds: 2));
      setState(() {
        MockCraneService.updateLoads(cranes);
      });
    }
  }

  Future<void> _handleLogout() async {
    await AuthService.logout();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => LoginScreen(
          themeMode: widget.themeMode,
          onThemeChanged: widget.onThemeChanged,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Crane Dashboard'),
        centerTitle: true,
        actions: [
          ThemeModeSelector(
            currentMode: widget.themeMode,
            onThemeModeChanged: widget.onThemeChanged,
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _handleLogout,
            tooltip: 'Logout',
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.9,
        ),
        itemCount: cranes.length,
        itemBuilder: (context, index) {
          return CraneCard(
            crane: cranes[index],
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => CraneDetailScreen(crane: cranes[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
