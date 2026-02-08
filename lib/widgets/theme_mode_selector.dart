import 'package:flutter/material.dart';

/// Shows a menu to pick Light / Dark / System theme and calls [onThemeModeChanged].
class ThemeModeSelector extends StatelessWidget {
  final ThemeMode currentMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  const ThemeModeSelector({
    Key? key,
    required this.currentMode,
    required this.onThemeModeChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<ThemeMode>(
      tooltip: 'Theme',
      icon: Icon(
        _iconFor(currentMode),
        color: Theme.of(context).iconTheme.color,
      ),
      onSelected: onThemeModeChanged,
      itemBuilder: (context) => [
        _buildItem(context, ThemeMode.light, Icons.light_mode, 'Light'),
        _buildItem(context, ThemeMode.dark, Icons.dark_mode, 'Dark'),
        _buildItem(context, ThemeMode.system, Icons.brightness_auto, 'Auto'),
      ],
    );
  }

  PopupMenuItem<ThemeMode> _buildItem(
    BuildContext context,
    ThemeMode mode,
    IconData icon,
    String label,
  ) {
    final isSelected = currentMode == mode;
    return PopupMenuItem<ThemeMode>(
      value: mode,
      child: Row(
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: 12),
          Text(label),
          if (isSelected) ...[
            const Spacer(),
            Icon(Icons.check, size: 18, color: Theme.of(context).colorScheme.primary),
          ],
        ],
      ),
    );
  }

  IconData _iconFor(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return Icons.light_mode;
      case ThemeMode.dark:
        return Icons.dark_mode;
      case ThemeMode.system:
        return Icons.brightness_auto;
    }
  }
}
