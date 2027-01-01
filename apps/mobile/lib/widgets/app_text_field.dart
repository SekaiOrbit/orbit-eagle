import 'package:flutter/material.dart';

import '../theme/eagle_theme.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hintText,
    this.errorText,
    this.obscureWithToggle = false,
    this.keyboardType,
    this.textInputAction,
  });

  final TextEditingController controller;
  final String label;
  final String? hintText;
  final String? errorText;
  final bool obscureWithToggle;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _obscured = widget.obscureWithToggle;

  @override
  Widget build(BuildContext context) {
    final t = context.eagle;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: textTheme.bodySmall?.copyWith(color: t.textPrimary),
        ),
        SizedBox(height: t.space8),
        TextField(
          controller: widget.controller,
          obscureText: _obscured,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          style: textTheme.bodyMedium,
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: textTheme.bodyMedium?.copyWith(color: t.textSecondary),
            filled: true,
            fillColor: t.surfaceAlt,
            contentPadding: EdgeInsets.symmetric(
              horizontal: t.space16,
              vertical: t.space12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(t.inputRadius),
              borderSide: BorderSide(color: t.outline),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(t.inputRadius),
              borderSide: BorderSide(color: t.outline),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(t.inputRadius),
              borderSide: BorderSide(color: t.textPrimary, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(t.inputRadius),
              borderSide: BorderSide(color: t.danger),
            ),
            suffixIcon: widget.obscureWithToggle
                ? IconButton(
                    tooltip: _obscured ? 'Show token' : 'Hide token',
                    icon: Icon(
                      _obscured ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                      color: t.textSecondary,
                    ),
                    onPressed: () => setState(() => _obscured = !_obscured),
                  )
                : null,
          ),
        ),
        if (widget.errorText != null && widget.errorText!.isNotEmpty) ...[
          SizedBox(height: t.space4),
          Text(
            widget.errorText!,
            style: textTheme.bodySmall?.copyWith(color: t.danger),
          ),
        ],
      ],
    );
  }
}
