import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:localsend_app/config/theme.dart';
import 'package:localsend_app/gen/strings.g.dart';
import 'package:localsend_app/pages/home_page.dart';
import 'package:localsend_app/pages/home_page_controller.dart';
import 'package:localsend_app/pages/receive_history_page.dart';
import 'package:localsend_app/pages/web_share_page.dart';
import 'package:localsend_app/provider/animation_provider.dart';
import 'package:localsend_app/provider/local_ip_provider.dart';
import 'package:localsend_app/provider/network/server/server_provider.dart';
import 'package:localsend_app/provider/settings_provider.dart';
import 'package:localsend_app/widget/ios_large_title.dart';
import 'package:localsend_app/widget/responsive_list_view.dart';
import 'package:refena_flutter/addons.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

/// Receive tab, iOS "AirDrop"-like layout (personal fork).
class ReceiveTab extends StatelessWidget {
  const ReceiveTab();

  @override
  Widget build(BuildContext context) {
    final alias = context.watch(settingsProvider.select((s) => s.alias));
    final serverState = context.watch(serverProvider);
    final localIps = context.watch(localIpProvider.select((s) => s.localIps));
    final theme = Theme.of(context);
    final online = serverState != null;


    return ResponsiveListView(
      padding: const EdgeInsets.only(top: 12, left: 16, right: 16, bottom: 30),
      children: [
        IosLargeTitle(
          t.receiveTab.title,
          trailing: IconButton(
            tooltip: t.receiveHistoryPage.title,
            icon: const Icon(CupertinoIcons.clock, size: 26),
            onPressed: () async => context.push(() => const ReceiveHistoryPage()),
          ),
        ),
        const SizedBox(height: 18),
        Center(child: _RadarAvatar(active: online)),
        const SizedBox(height: 18),
        Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              serverState?.alias ?? alias,
              style: theme.textTheme.headlineSmall?.copyWith(fontSize: 28, letterSpacing: -0.5),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: (online ? IosColors.green : theme.colorScheme.onSurfaceVariant).withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: online ? IosColors.green : theme.colorScheme.onSurfaceVariant),
                ),
                const SizedBox(width: 7),
                Text(
                  online && localIps.isNotEmpty ? '${t.general.online} · ${localIps.first}' : (online ? t.general.online : t.general.offline),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: online ? const Color(0xFF248A3D) : theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 40),
        IosGroup(
          children: [
            InkWell(
              onTap: () async => context.global.dispatchAsync(NavigateAction.push(const WebSharePage())),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                child: Row(
                  children: [
                    Icon(CupertinoIcons.link, color: theme.colorScheme.primary, size: 22),
                    const SizedBox(width: 12),
                    Expanded(child: Text(t.receiveTab.link, style: theme.textTheme.bodyLarge)),
                    Icon(CupertinoIcons.chevron_forward, size: 18, color: theme.colorScheme.outline),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Device icon with softly pulsing rings while the server is running.
class _RadarAvatar extends StatefulWidget {
  final bool active;

  const _RadarAvatar({required this.active});

  @override
  State<_RadarAvatar> createState() => _RadarAvatarState();
}

class _RadarAvatarState extends State<_RadarAvatar> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 2400));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final animations = context.watch(animationProvider);
    final visible = context.watch(homePageControllerProvider.select((s) => s.currentTab)) == HomeTab.receive;
    final run = widget.active && animations && visible;
    if (run && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!run && _controller.isAnimating) {
      _controller.stop();
    }

    const size = 168.0;
    const core = 92.0;
    return SizedBox(
      width: size,
      height: size,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            alignment: Alignment.center,
            children: [
              if (run)
                for (final offset in const [0.0, 0.5])
                  Builder(
                    builder: (context) {
                      final p = (_controller.value + offset) % 1.0;
                      final d = core + (size - core) * p;
                      return Container(
                        width: d,
                        height: d,
                        decoration: BoxDecoration(shape: BoxShape.circle, color: primary.withValues(alpha: 0.18 * (1 - p))),
                      );
                    },
                  ),
              child!,
            ],
          );
        },
        child: Container(
          width: core,
          height: core,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: widget.active ? primary : Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          child: const Icon(CupertinoIcons.antenna_radiowaves_left_right, color: Colors.white, size: 42),
        ),
      ),
    );
  }
}
