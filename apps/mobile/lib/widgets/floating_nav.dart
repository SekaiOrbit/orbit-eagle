import 'package:flutter/material.dart';

import '../theme/eagle_theme.dart';

class FloatingNavItem {
  const FloatingNavItem({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;
}

class FloatingNav extends StatelessWidget {
  const FloatingNav({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<FloatingNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final t = context.eagle;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(t.space16, 0, t.space16, t.space16),
        child: Center(
          heightFactor: 1,
          child: Container(
            padding: EdgeInsets.all(t.space8),
            decoration: BoxDecoration(
              color: t.inverse,
              borderRadius: BorderRadius.circular(t.pillRadius),
              boxShadow: t.cardShadow,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < items.length; i++) ...[
                  if (i > 0) SizedBox(width: t.space8),
                  _NavPillButton(
                    item: items[i],
                    selected: i == selectedIndex,
                    onTap: () => onSelected(i),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavPillButton extends StatelessWidget {
  const _NavPillButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final FloatingNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.eagle;
    final fg = selected ? t.onAccent : t.onInverse;

    return Material(
      color: selected ? t.accent : Colors.transparent,
      borderRadius: BorderRadius.circular(t.pillRadius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(t.pillRadius),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: selected ? t.space16 : t.space12,
              vertical: t.space12,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(item.icon, color: fg, size: 20),
                if (selected) ...[
                  SizedBox(width: t.space8),
                  Text(
                    item.label,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: fg,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
