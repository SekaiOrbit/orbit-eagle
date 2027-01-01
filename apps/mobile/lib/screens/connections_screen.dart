import 'package:flutter/material.dart';

import '../models/connection.dart';
import '../theme/eagle_theme.dart';
import '../widgets/connection_card.dart';
import '../widgets/primary_button.dart';

class ConnectionsScreen extends StatelessWidget {
  const ConnectionsScreen({
    super.key,
    required this.connections,
    required this.loading,
    required this.error,
    required this.onRetryLoad,
    required this.onAddConnection,
    required this.onOpenConnection,
    required this.onDeleteConnection,
  });

  final List<ServiceConnection> connections;
  final bool loading;
  final String? error;
  final VoidCallback onRetryLoad;
  final VoidCallback onAddConnection;
  final ValueChanged<ServiceConnection> onOpenConnection;
  final ValueChanged<ServiceConnection> onDeleteConnection;

  @override
  Widget build(BuildContext context) {
    final t = context.eagle;
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isTwoColumn = constraints.maxWidth >= 600;

        return ListView(
          padding: EdgeInsets.fromLTRB(
            t.space16,
            t.space24,
            t.space16,
            t.space32 * 3,
          ),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text('Connections', style: textTheme.headlineMedium),
                ),
                if (connections.isNotEmpty)
                  Material(
                    color: t.accent,
                    borderRadius: BorderRadius.circular(t.pillRadius),
                    child: InkWell(
                      onTap: onAddConnection,
                      borderRadius: BorderRadius.circular(t.pillRadius),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: t.space16,
                            vertical: t.space12,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.add_rounded, size: 18, color: t.onAccent),
                              SizedBox(width: t.space4),
                              Text(
                                'Add',
                                style: textTheme.bodySmall?.copyWith(
                                  color: t.onAccent,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(height: t.space16),
            if (loading)
              _ConnectionsSkeleton()
            else if (error != null)
              _ErrorCard(error: error!, onRetry: onRetryLoad)
            else if (connections.isEmpty)
              _EmptyConnectionsCard(onAddConnection: onAddConnection)
            else if (isTwoColumn)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: connections.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: t.space12,
                  mainAxisSpacing: t.space12,
                  childAspectRatio: 2.1,
                ),
                itemBuilder: (context, index) {
                  final conn = connections[index];
                  return ConnectionCard(
                    connection: conn,
                    onTap: () => onOpenConnection(conn),
                    onDelete: () => onDeleteConnection(conn),
                  );
                },
              )
            else
              Column(
                children: [
                  for (var i = 0; i < connections.length; i++) ...[
                    if (i > 0) SizedBox(height: t.space12),
                    ConnectionCard(
                      connection: connections[i],
                      onTap: () => onOpenConnection(connections[i]),
                      onDelete: () => onDeleteConnection(connections[i]),
                    ),
                  ],
                ],
              ),
          ],
        );
      },
    );
  }
}

class _EmptyConnectionsCard extends StatelessWidget {
  const _EmptyConnectionsCard({required this.onAddConnection});

  final VoidCallback onAddConnection;

  @override
  Widget build(BuildContext context) {
    final t = context.eagle;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.all(t.space24),
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(t.cardRadius),
        boxShadow: t.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.hub_outlined, color: t.textSecondary, size: 28),
          SizedBox(height: t.space12),
          Text(
            'Add a service URL and token to inspect endpoints directly from your device.',
            style: textTheme.bodyMedium?.copyWith(color: t.textSecondary),
          ),
          SizedBox(height: t.space16),
          PrimaryButton(
            label: 'Add connection',
            icon: Icons.add_rounded,
            onPressed: onAddConnection,
          ),
        ],
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.error, required this.onRetry});

  final String error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final t = context.eagle;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.all(t.space16),
      decoration: BoxDecoration(
        color: t.surface,
        borderRadius: BorderRadius.circular(t.cardRadius),
        boxShadow: t.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Could not load connections', style: textTheme.titleMedium),
          SizedBox(height: t.space8),
          Text(error, style: textTheme.bodyMedium?.copyWith(color: t.danger)),
          SizedBox(height: t.space16),
          PrimaryButton(
            label: 'Retry',
            icon: Icons.refresh_rounded,
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}

class _ConnectionsSkeleton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final t = context.eagle;
    return Column(
      children: [
        for (var i = 0; i < 2; i++) ...[
          if (i > 0) SizedBox(height: t.space12),
          Container(
            height: 96,
            decoration: BoxDecoration(
              color: t.surfaceAlt,
              borderRadius: BorderRadius.circular(t.cardRadius),
            ),
          ),
        ],
      ],
    );
  }
}
