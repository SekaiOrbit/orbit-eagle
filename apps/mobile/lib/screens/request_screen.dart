import 'package:flutter/material.dart';

import '../models/connection.dart';
import '../theme/eagle_theme.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';
import '../widgets/status_pill.dart';

typedef ExecuteRequestFn = Future<RequestResponseData> Function(
  ServiceConnection connection,
  String path,
  String method,
);

class RequestScreen extends StatefulWidget {
  const RequestScreen({
    super.key,
    required this.connection,
    required this.onExecute,
    required this.onResult,
  });

  final ServiceConnection connection;
  final ExecuteRequestFn onExecute;
  final ValueChanged<RequestResponseData> onResult;

  @override
  State<RequestScreen> createState() => _RequestScreenState();
}

class _RequestScreenState extends State<RequestScreen> {
  static const _methods = ['GET', 'POST', 'PUT', 'PATCH', 'DELETE'];

  final _pathController = TextEditingController(text: '/');
  String _selectedMethod = 'GET';
  bool _running = false;
  RequestResponseData? _result;

  @override
  void dispose() {
    _pathController.dispose();
    super.dispose();
  }

  Future<void> _run() async {
    setState(() => _running = true);
    try {
      final res = await widget.onExecute(
        widget.connection,
        _pathController.text.trim(),
        _selectedMethod,
      );
      if (!mounted) return;
      setState(() {
        _result = res;
        _running = false;
      });
      widget.onResult(res);
    } catch (err) {
      if (!mounted) return;
      final res = RequestResponseData(
        ok: false,
        statusCode: 0,
        elapsedMs: 0,
        body: '',
        error: err.toString(),
      );
      setState(() {
        _result = res;
        _running = false;
      });
      widget.onResult(res);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.eagle;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: t.background,
        foregroundColor: t.textPrimary,
        elevation: 0,
        title: Text(widget.connection.name, style: textTheme.titleMedium),
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(t.space16),
          children: [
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
                  Text(
                    widget.connection.host,
                    style: textTheme.bodySmall,
                  ),
                  SizedBox(height: t.space12),
                  AppTextField(
                    controller: _pathController,
                    label: 'Path',
                    hintText: '/api/health',
                    textInputAction: TextInputAction.done,
                  ),
                  SizedBox(height: t.space16),
                  Text(
                    'Method',
                    style: textTheme.bodySmall?.copyWith(color: t.textPrimary),
                  ),
                  SizedBox(height: t.space8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (var i = 0; i < _methods.length; i++) ...[
                          if (i > 0) SizedBox(width: t.space8),
                          _MethodChip(
                            label: _methods[i],
                            selected: _selectedMethod == _methods[i],
                            onTap: () => setState(() => _selectedMethod = _methods[i]),
                          ),
                        ],
                      ],
                    ),
                  ),
                  SizedBox(height: t.space16),
                  PrimaryButton(
                    label: 'Run',
                    icon: Icons.play_arrow_rounded,
                    loading: _running,
                    onPressed: _run,
                  ),
                ],
              ),
            ),
            if (_running) ...[
              SizedBox(height: t.space12),
              _ResultSkeleton(),
            ] else if (_result != null) ...[
              SizedBox(height: t.space12),
              _ResultCard(result: _result!, onRetry: _run),
            ],
          ],
        ),
      ),
    );
  }
}

class _MethodChip extends StatelessWidget {
  const _MethodChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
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
            child: Center(
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: fg,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ResultSkeleton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final t = context.eagle;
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
          Container(
            width: 120,
            height: 24,
            decoration: BoxDecoration(
              color: t.surfaceAlt,
              borderRadius: BorderRadius.circular(t.pillRadius),
            ),
          ),
          SizedBox(height: t.space12),
          Container(
            width: double.infinity,
            height: 96,
            decoration: BoxDecoration(
              color: t.surfaceAlt,
              borderRadius: BorderRadius.circular(t.inputRadius),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({
    required this.result,
    required this.onRetry,
  });

  final RequestResponseData result;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final t = context.eagle;
    final textTheme = Theme.of(context).textTheme;

    final pill = result.error.isNotEmpty
        ? const StatusPill(
            label: 'Failed',
            icon: Icons.error_outline,
            kind: EagleStatusKind.danger,
          )
        : result.ok
            ? StatusPill(
                label: '${result.statusCode} OK',
                icon: Icons.check_circle_outline,
                kind: EagleStatusKind.success,
              )
            : StatusPill(
                label: 'HTTP ${result.statusCode}',
                icon: Icons.warning_amber_rounded,
                kind: EagleStatusKind.danger,
              );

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
          Row(
            children: [
              pill,
              const Spacer(),
              Text(
                '${result.elapsedMs} ms',
                style: textTheme.bodySmall,
              ),
            ],
          ),
          SizedBox(height: t.space12),
          if (result.error.isNotEmpty) ...[
            Text(
              result.error,
              style: textTheme.bodyMedium?.copyWith(color: t.danger),
            ),
            SizedBox(height: t.space12),
            PrimaryButton(
              label: 'Retry',
              icon: Icons.refresh_rounded,
              onPressed: onRetry,
            ),
          ] else
            Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxHeight: 320),
              padding: EdgeInsets.all(t.space12),
              decoration: BoxDecoration(
                color: t.surfaceAlt,
                borderRadius: BorderRadius.circular(t.inputRadius),
              ),
              child: SingleChildScrollView(
                child: SelectableText(
                  result.body,
                  style: textTheme.bodySmall?.copyWith(
                    fontFamily: 'monospace',
                    color: t.textPrimary,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
