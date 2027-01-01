import 'package:flutter/material.dart';

import '../theme/eagle_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
    required this.coreVersion,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;
  final String coreVersion;

  @override
  Widget build(BuildContext context) {
    final t = context.eagle;
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: EdgeInsets.fromLTRB(
        t.space16,
        t.space24,
        t.space16,
        t.space32 * 3,
      ),
      children: [
        Text('Settings', style: textTheme.headlineMedium),
        SizedBox(height: t.space16),
        Container(
          padding: EdgeInsets.all(t.space16),
          decoration: BoxDecoration(
            color: t.surface,
            borderRadius: BorderRadius.circular(t.cardRadius),
            boxShadow: t.cardShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Appearance', style: textTheme.titleMedium),
              SizedBox(height: t.space12),
              Wrap(
                spacing: t.space8,
                runSpacing: t.space8,
                children: [
                  _ThemeChoiceChip(
                    label: 'System',
                    icon: Icons.brightness_auto_outlined,
                    selected: themeMode == ThemeMode.system,
                    onTap: () => onThemeModeChanged(ThemeMode.system),
                  ),
                  _ThemeChoiceChip(
                    label: 'Light',
                    icon: Icons.light_mode_outlined,
                    selected: themeMode == ThemeMode.light,
                    onTap: () => onThemeModeChanged(ThemeMode.light),
                  ),
                  _ThemeChoiceChip(
                    label: 'Dark',
                    icon: Icons.dark_mode_outlined,
                    selected: themeMode == ThemeMode.dark,
                    onTap: () => onThemeModeChanged(ThemeMode.dark),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: t.space12),
        Container(
          padding: EdgeInsets.all(t.space16),
          decoration: BoxDecoration(
            color: t.surface,
            borderRadius: BorderRadius.circular(t.cardRadius),
            boxShadow: t.cardShadow,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Core version', style: textTheme.titleMedium),
                    SizedBox(height: t.space4),
                    Text(
                      'Rust core bridge',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: t.space12,
                  vertical: t.space8,
                ),
                decoration: BoxDecoration(
                  color: t.surfaceAlt,
                  borderRadius: BorderRadius.circular(t.pillRadius),
                ),
                child: Text(
                  coreVersion,
                  style: textTheme.bodySmall?.copyWith(color: t.textPrimary),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ThemeChoiceChip extends StatelessWidget {
  const _ThemeChoiceChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.eagle;
    final fg = selected ? t.onAccent : t.textPrimary;

    return Material(
      color: selected ? t.accent : t.surfaceAlt,
      borderRadius: BorderRadius.circular(t.pillRadius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(t.pillRadius),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: t.space16, vertical: t.space12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 18, color: fg),
                SizedBox(width: t.space8),
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: fg,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
