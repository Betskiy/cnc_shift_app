import 'package:flutter/material.dart';
import '../theme/cnc_theme.dart';

class ThemeSwitcherButton extends StatelessWidget {
  const ThemeSwitcherButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CncThemeController.instance.themeMode,
      builder: (context, currentMode, _) {
        final icon = switch (currentMode) {
          ThemeMode.dark => Icons.dark_mode_outlined,
          ThemeMode.light => Icons.light_mode_outlined,
          ThemeMode.system => Icons.brightness_auto_outlined,
        };

        return IconButton(
          tooltip: 'Тема оформления',
          icon: Icon(icon),
          onPressed: () => _openThemeSheet(context, currentMode),
        );
      },
    );
  }

  void _openThemeSheet(BuildContext context, ThemeMode currentMode) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return ValueListenableBuilder<ThemeMode>(
          valueListenable: CncThemeController.instance.themeMode,
          builder: (context, mode, _) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Тема оформления',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _ThemeOptionTile(
                      title: 'Как на устройстве',
                      subtitle: 'Автоматически подстраивается под систему',
                      icon: Icons.brightness_auto_outlined,
                      selected: mode == ThemeMode.system,
                      onTap: () {
                        CncThemeController.instance.setThemeMode(ThemeMode.system);
                        Navigator.pop(sheetContext);
                      },
                    ),
                    _ThemeOptionTile(
                      title: 'Тёмная',
                      subtitle: 'Тёмный графит/уголь с медно-янтарными акцентами',
                      icon: Icons.dark_mode_outlined,
                      selected: mode == ThemeMode.dark,
                      onTap: () {
                        CncThemeController.instance.setThemeMode(ThemeMode.dark);
                        Navigator.pop(sheetContext);
                      },
                    ),
                    _ThemeOptionTile(
                      title: 'Светлая',
                      subtitle: 'Светлый фон с тёплыми медно-янтарными акцентами',
                      icon: Icons.light_mode_outlined,
                      selected: mode == ThemeMode.light,
                      onTap: () {
                        CncThemeController.instance.setThemeMode(ThemeMode.light);
                        Navigator.pop(sheetContext);
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _ThemeOptionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _ThemeOptionTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      tileColor: selected ? colorScheme.primary.withValues(alpha: 0.14) : null,
      leading: Icon(
        icon,
        color: selected ? colorScheme.primary : colorScheme.onSurfaceVariant,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
      subtitle: Text(subtitle),
      trailing: selected
          ? Icon(Icons.check_circle, color: colorScheme.primary)
          : null,
      onTap: onTap,
    );
  }
}
