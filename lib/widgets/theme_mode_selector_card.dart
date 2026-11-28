import 'package:flutter/material.dart';
import '../theme/cnc_theme.dart';

class ThemeModeSelectorCard extends StatelessWidget {
  const ThemeModeSelectorCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surface = isDark ? CncColors.darkSurface : CncColors.lightSurface;
    final border = isDark ? CncColors.darkBorder : CncColors.lightBorder;
    final textPrimary =
    isDark ? CncColors.darkTextPrimary : CncColors.lightTextPrimary;
    final textSecondary =
    isDark ? CncColors.darkTextSecondary : CncColors.lightTextSecondary;

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: CncThemeController.instance.themeMode,
      builder: (context, currentMode, _) {
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Оформление',
                style: TextStyle(
                  color: textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Выберите тему вручную или оставьте как на устройстве',
                style: TextStyle(color: textSecondary, fontSize: 12),
              ),
              const SizedBox(height: 12),
              SegmentedButton<ThemeMode>(
                showSelectedIcon: false,
                style: SegmentedButton.styleFrom(
                  selectedBackgroundColor:
                  CncColors.copper.withValues(alpha: isDark ? 0.24 : 0.18),
                  selectedForegroundColor:
                  isDark ? CncColors.amber : CncColors.copperDark,
                  foregroundColor: textSecondary,
                  side: BorderSide(color: border),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                segments: const [
                  ButtonSegment<ThemeMode>(
                    value: ThemeMode.system,
                    icon: Icon(Icons.phone_android, size: 16),
                    label: Text('Система'),
                  ),
                  ButtonSegment<ThemeMode>(
                    value: ThemeMode.dark,
                    icon: Icon(Icons.dark_mode, size: 16),
                    label: Text('Тёмная'),
                  ),
                  ButtonSegment<ThemeMode>(
                    value: ThemeMode.light,
                    icon: Icon(Icons.light_mode, size: 16),
                    label: Text('Светлая'),
                  ),
                ],
                selected: <ThemeMode>{currentMode},
                onSelectionChanged: (selection) {
                  CncThemeController.instance.setThemeMode(selection.first);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}