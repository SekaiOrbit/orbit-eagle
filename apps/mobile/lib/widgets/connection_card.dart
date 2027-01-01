import 'package:flutter/material.dart';

import '../models/connection.dart';
import '../theme/eagle_theme.dart';
import 'status_pill.dart';

class ConnectionCard extends StatelessWidget {
  const ConnectionCard({
    super.key,
    required this.connection,
    required this.onTap,
    required this.onDelete,
  });

  final ServiceConnection connection;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final t = context.eagle;
    final textTheme = Theme.of(context).textTheme;

    final statusPill = _buildStatusPill(connection);
    final lastRunText = _formatLastRun(connection);

    return Material(
      color: t.surface,
      borderRadius: BorderRadius.circular(t.cardRadius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(t.cardRadius),
        child: Container(
          padding: EdgeInsets.all(t.space16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(t.cardRadius),
            boxShadow: t.cardShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      connection.name,
                      style: textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: t.space8),
                  statusPill,
                  IconButton(
                    tooltip: 'Remove connection',
                    onPressed: onDelete,
                    icon: Icon(Icons.delete_outline, color: t.textSecondary, size: 20),
                    constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                  ),
                ],
              ),
              SizedBox(height: t.space4),
              Text(
                connection.host,
                style: textTheme.bodyMedium?.copyWith(color: t.textSecondary),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (lastRunText != null) ...[
                SizedBox(height: t.space8),
                Text(
                  lastRunText,
                  style: textTheme.bodySmall,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  StatusPill _buildStatusPill(ServiceConnection conn) {
    if (conn.lastError != null && conn.lastError!.isNotEmpty) {
      return const StatusPill(
        label: 'Error',
        icon: Icons.error_outline,
        kind: EagleStatusKind.danger,
      );
    }
    final code = conn.lastStatusCode;
    if (code == null) {
      return const StatusPill(
        label: 'Ready',
        icon: Icons.radio_button_unchecked,
        kind: EagleStatusKind.neutral,
      );
    }
    if (code >= 200 && code < 300) {
      return StatusPill(
        label: '$code OK',
        icon: Icons.check_circle_outline,
        kind: EagleStatusKind.success,
      );
    }
    return StatusPill(
      label: 'HTTP $code',
      icon: Icons.warning_amber_rounded,
      kind: EagleStatusKind.danger,
    );
  }

  String? _formatLastRun(ServiceConnection conn) {
    final checkedMs = conn.lastCheckedAtMs;
    if (checkedMs == null) return null;
    final dt = DateTime.fromMillisecondsSinceEpoch(checkedMs);
    final hh = dt.hour.toString().padLeft(2, '0');
    final mm = dt.minute.toString().padLeft(2, '0');
    final latency = conn.lastElapsedMs != null ? ' · ${conn.lastElapsedMs} ms' : '';
    return 'Last run $hh:$mm$latency';
  }
}
