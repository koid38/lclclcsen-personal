import 'package:flutter/material.dart';

/// iOS-style large navigation title (personal fork).
/// Fixed height so every tab's title sits on the same baseline,
/// with or without trailing buttons.
class IosLargeTitle extends StatelessWidget {
  final String title;
  final Widget? trailing;

  const IosLargeTitle(this.title, {this.trailing, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 4, top: 8, bottom: 14),
      child: SizedBox(
        height: 44,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 34, height: 1.15, letterSpacing: -0.6),
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}

/// Square-ish tinted button with rounded corners for title bars (personal fork).
class IosHeaderButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  const IosHeaderButton({required this.icon, required this.tooltip, required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox(
            width: 42,
            height: 38,
            child: Icon(icon, size: 22, color: accent),
          ),
        ),
      ),
    );
  }
}

/// Caption above an inset-grouped card.
class IosSectionHeader extends StatelessWidget {
  final String title;

  const IosSectionHeader(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 7),
      child: Text(
        title.toUpperCase(),
        style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant, fontSize: 13),
      ),
    );
  }
}

/// White rounded card with rows separated by inset hairlines.
class IosGroup extends StatelessWidget {
  final List<Widget> children;
  final double dividerIndent;

  const IosGroup({required this.children, this.dividerIndent = 16, super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      if (i > 0) {
        rows.add(Divider(height: 0.5, thickness: 0.5, indent: dividerIndent, color: theme.colorScheme.outlineVariant));
      }
      rows.add(children[i]);
    }
    return Material(
      color: theme.cardColor,
      borderRadius: BorderRadius.circular(10),
      clipBehavior: Clip.antiAlias,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: rows),
    );
  }
}
