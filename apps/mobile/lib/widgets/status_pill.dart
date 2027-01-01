import 'package:flutter/material.dart';

import '../theme/eagle_theme.dart';

enum EagleStatusKind { success, warning, danger, info, neutral }

class StatusPill extends StatelessWidget {
  const StatusPill({
    super.key,
    required this.label,
    required this.icon,
    required this.kind,
  });

  final String label;
  final IconData icon;
  final EagleStatusKind kind;

  @override
  Widget build(BuildContext context) {
    final t = context.eagle;
    final color = switch (kind) {
      EagleStatusKind.success => t.success,
      EagleStatusKind.warning => t.warning,
      EagleStatusKind.danger => t.danger,
      EagleStatusKind.info => t.info,
      EagleStatusKind.neutral => t.textSecondary,
    };

    return Container(
      padding: EdgeInsets.symmetric(horizontal: t.space12, vertical: t.space4),
      decoration: BoxDecoration(
        color: t.surfaceAlt,
        borderRadius: BorderRadius.circular(t.pillRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          SizedBox(width: t.space4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
