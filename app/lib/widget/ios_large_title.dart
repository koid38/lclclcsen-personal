import 'package:flutter/material.dart';

/// iOS-style large navigation title (personal fork).
class IosLargeTitle extends StatelessWidget {
  final String title;
  final Widget? trailing;

  const IosLargeTitle(this.title, {this.trailing, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 8, top: 8, bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 34, height: 1.15, letterSpacing: -0.6),
            ),
          ),
          if (trailing != null) trailing!,
        ],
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
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: rows),
    );
  }
}
