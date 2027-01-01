import 'package:flutter/material.dart';

import '../theme/eagle_theme.dart';

class ConnectionsScreen extends StatelessWidget {
  const ConnectionsScreen({super.key});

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
        Text('Connections', style: textTheme.headlineMedium),
        SizedBox(height: t.space16),
        Container(
          padding: EdgeInsets.all(t.space24),
          decoration: BoxDecoration(
            color: t.surface,
            borderRadius: BorderRadius.circular(t.cardRadius),
            boxShadow: t.cardShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.hub_outlined,
                color: t.textSecondary,
                size: 28,
              ),
              SizedBox(height: t.space12),
              Text('No connections yet', style: textTheme.titleMedium),
              SizedBox(height: t.space8),
              Text(
                'Add a service connection here when connectors are enabled.',
                style: textTheme.bodyMedium?.copyWith(color: t.textSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
