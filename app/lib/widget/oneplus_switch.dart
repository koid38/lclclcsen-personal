import 'package:flutter/material.dart';

/// Toggle in the style of OxygenOS 15/16 (personal fork):
/// flat pill track, white round thumb, accent color when on.
class OnePlusSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;

  const OnePlusSwitch({required this.value, required this.onChanged, super.key});

  static const _width = 46.0;
  static const _height = 26.0;
  static const _thumb = 20.0;
  static const _pad = 3.0;

  @override
  Widget build(BuildContext context) {
    final enabled = onChanged != null;
    final accent = Theme.of(context).colorScheme.primary;
    final track = value ? accent : const Color(0xFFD8D8DC);
    return Semantics(
      toggled: value,
      enabled: enabled,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: enabled ? () => onChanged!(!value) : null,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 2),
          child: Opacity(
            opacity: enabled ? 1 : 0.4,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              width: _width,
              height: _height,
              decoration: BoxDecoration(color: track, borderRadius: BorderRadius.circular(_height / 2)),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOut,
                alignment: value ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.all(_pad),
                  width: _thumb,
                  height: _thumb,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: Color(0x22000000), blurRadius: 2, offset: Offset(0, 1))],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
