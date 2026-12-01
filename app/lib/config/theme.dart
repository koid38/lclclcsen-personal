import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:localsend_app/model/persistence/color_mode.dart';
import 'package:localsend_app/provider/device_info_provider.dart';
import 'package:localsend_app/util/native/platform_check.dart';
import 'package:localsend_app/util/ui/dynamic_colors.dart';
import 'package:refena_flutter/refena_flutter.dart';

/// iOS-like palette (personal fork).
class IosColors {
  static const blueLight = Color(0xFF007AFF);
  static const blueDark = Color(0xFF0A84FF);

  // Page background ("systemGroupedBackground")
  static const groupedBgLight = Color(0xFFF2F2F7);
  static const groupedBgDark = Color(0xFF000000);

  // Cells / cards ("secondarySystemGroupedBackground")
  static const cellLight = Color(0xFFFFFFFF);
  static const cellDark = Color(0xFF1C1C1E);

  // Filled controls ("tertiarySystemFill"-ish, opaque)
  static const fillLight = Color(0xFFE9E9EE);
  static const fillDark = Color(0xFF2C2C2E);

  // Hairline separators
  static const separatorLight = Color(0xFFD1D1D6);
  static const separatorDark = Color(0xFF38383A);

  static const secondaryLabelLight = Color(0xFF8A8A8E);
  static const secondaryLabelDark = Color(0xFF98989F);

  static const green = Color(0xFF34C759);
  static const red = Color(0xFFFF3B30);
  static const orange = Color(0xFFFF9500);
}

const iosFontFamily = 'Geist';

const _radius = 10.0;
final _borderRadius = BorderRadius.circular(_radius);

ThemeData getTheme(ColorMode colorMode, Color customColor, Brightness brightness, DynamicColors? dynamicColors) {
  final colorScheme = _determineColorScheme(colorMode, customColor, brightness, dynamicColors);
  final dark = brightness == Brightness.dark;
  final cell = colorScheme.surfaceContainerLow;
  final secondaryLabel = colorScheme.onSurfaceVariant;

  final baseText = (dark ? Typography.material2021().white : Typography.material2021().black).apply(fontFamily: iosFontFamily);
  final textTheme = baseText.copyWith(
    displaySmall: baseText.displaySmall?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.5),
    headlineMedium: baseText.headlineMedium?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.4),
    headlineSmall: baseText.headlineSmall?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.3),
    titleLarge: baseText.titleLarge?.copyWith(fontWeight: FontWeight.w600, letterSpacing: -0.3),
    titleMedium: baseText.titleMedium?.copyWith(fontWeight: FontWeight.w600, letterSpacing: -0.2),
    bodyLarge: baseText.bodyLarge?.copyWith(fontSize: 17, letterSpacing: -0.3),
    bodyMedium: baseText.bodyMedium?.copyWith(fontSize: 15, letterSpacing: -0.2),
  );

  final noBorder = OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(10));

  return ThemeData(
    colorScheme: colorScheme,
    useMaterial3: true,
    brightness: brightness,
    fontFamily: iosFontFamily,
    textTheme: textTheme,
    visualDensity: VisualDensity.standard,
    scaffoldBackgroundColor: colorScheme.surface,
    canvasColor: colorScheme.surface,
    cardColor: cell,
    dividerColor: colorScheme.outlineVariant,
    splashFactory: NoSplash.splashFactory,
    highlightColor: dark ? Colors.white10 : Colors.black.withValues(alpha: 0.05),
    cupertinoOverrideTheme: CupertinoThemeData(
      brightness: brightness,
      primaryColor: colorScheme.primary,
      scaffoldBackgroundColor: colorScheme.surface,
      barBackgroundColor: (dark ? const Color(0xFF161618) : const Color(0xFFF9F9F9)).withValues(alpha: 0.92),
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.windows: CupertinoPageTransitionsBuilder(),
        TargetPlatform.linux: CupertinoPageTransitionsBuilder(),
      },
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      elevation: 0,
      centerTitle: true,
      foregroundColor: colorScheme.onSurface,
      iconTheme: IconThemeData(color: colorScheme.primary),
      actionsIconTheme: IconThemeData(color: colorScheme.primary),
      titleTextStyle: textTheme.titleMedium?.copyWith(fontSize: 17, color: colorScheme.onSurface),
    ),
    actionIconTheme: ActionIconThemeData(
      backButtonIconBuilder: (context) => const Icon(CupertinoIcons.back, size: 28),
      closeButtonIconBuilder: (context) => const Icon(CupertinoIcons.xmark, size: 22),
    ),
    cardTheme: CardThemeData(
      color: cell,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: _borderRadius),
    ),
    listTileTheme: ListTileThemeData(
      tileColor: Colors.transparent,
      iconColor: colorScheme.primary,
      subtitleTextStyle: textTheme.bodyMedium?.copyWith(color: secondaryLabel, fontSize: 13),
      shape: RoundedRectangleBorder(borderRadius: _borderRadius),
    ),
    dividerTheme: DividerThemeData(color: colorScheme.outlineVariant, thickness: 0.5, space: 0.5),
    dialogTheme: DialogThemeData(
      backgroundColor: dark ? const Color(0xFF2C2C2E) : const Color(0xFFF7F7F9),
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      titleTextStyle: textTheme.titleMedium?.copyWith(fontSize: 17, color: colorScheme.onSurface),
      contentTextStyle: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurface),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      showDragHandle: true,
      dragHandleColor: colorScheme.outline,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(10))),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: dark ? const Color(0xFF2C2C2E) : Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: _borderRadius),
    ),
    menuTheme: MenuThemeData(
      style: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(dark ? const Color(0xFF2C2C2E) : Colors.white),
        surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
        shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: _borderRadius)),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: dark ? const Color(0xFF2C2C2E) : const Color(0xFF1C1C1E),
      contentTextStyle: textTheme.bodyMedium?.copyWith(color: Colors.white),
      shape: RoundedRectangleBorder(borderRadius: _borderRadius),
      elevation: 0,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: dark ? const Color(0xFF161618) : const Color(0xFFF9F9F9),
      surfaceTintColor: Colors.transparent,
      indicatorColor: Colors.transparent,
      elevation: 0,
      height: 58,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(size: 26, color: states.contains(WidgetState.selected) ? colorScheme.primary : secondaryLabel),
      ),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => TextStyle(
          fontFamily: iosFontFamily,
          fontSize: 10.5,
          fontWeight: FontWeight.w500,
          color: states.contains(WidgetState.selected) ? colorScheme.primary : secondaryLabel,
        ),
      ),
    ),
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: cell,
      indicatorColor: Colors.transparent,
      selectedIconTheme: IconThemeData(color: colorScheme.primary),
      selectedLabelTextStyle: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.w600),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colorScheme.secondaryContainer,
      border: noBorder,
      focusedBorder: noBorder,
      enabledBorder: noBorder,
      hintStyle: TextStyle(color: secondaryLabel),
      contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: const WidgetStatePropertyAll(Colors.white),
      trackColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected) ? IosColors.green : (dark ? const Color(0xFF39393D) : const Color(0xFFE9E9EA)),
      ),
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      thumbIcon: const WidgetStatePropertyAll(Icon(null)),
    ),
    checkboxTheme: CheckboxThemeData(
      shape: const CircleBorder(),
      side: BorderSide(color: colorScheme.outline, width: 1.5),
      fillColor: WidgetStateProperty.resolveWith((states) => states.contains(WidgetState.selected) ? colorScheme.primary : Colors.transparent),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: colorScheme.primary,
      linearTrackColor: colorScheme.secondaryContainer,
      linearMinHeight: 4,
      borderRadius: BorderRadius.circular(2),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: colorScheme.secondaryContainer,
        foregroundColor: colorScheme.primary,
        elevation: 0,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: _borderRadius),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        textStyle: const TextStyle(fontFamily: iosFontFamily, fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: colorScheme.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: _borderRadius),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        textStyle: const TextStyle(fontFamily: iosFontFamily, fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: colorScheme.primary,
        side: BorderSide.none,
        backgroundColor: colorScheme.secondaryContainer,
        shape: RoundedRectangleBorder(borderRadius: _borderRadius),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: colorScheme.primary,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: _borderRadius),
        textStyle: const TextStyle(fontFamily: iosFontFamily, fontSize: 16, fontWeight: FontWeight.w500),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(foregroundColor: colorScheme.primary),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: colorScheme.primary,
      foregroundColor: Colors.white,
      elevation: 0,
      highlightElevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: SegmentedButton.styleFrom(
        backgroundColor: colorScheme.secondaryContainer,
        selectedBackgroundColor: cell,
        selectedForegroundColor: colorScheme.onSurface,
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),
  );
}

Future<void> updateSystemOverlayStyle(BuildContext context) async {
  final brightness = Theme.of(context).brightness;
  await updateSystemOverlayStyleWithBrightness(brightness);
}

Future<void> updateSystemOverlayStyleWithBrightness(Brightness brightness) async {
  if (checkPlatform([TargetPlatform.android])) {
    // See https://github.com/flutter/flutter/issues/90098
    final darkMode = brightness == Brightness.dark;
    final androidSdkInt = RefenaScope.defaultRef.read(deviceInfoProvider).androidSdkInt ?? 0;
    final bool edgeToEdge = androidSdkInt >= 29;

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge); // ignore: unawaited_futures

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: brightness == Brightness.light ? Brightness.dark : Brightness.light,
        systemNavigationBarColor: edgeToEdge ? Colors.transparent : (darkMode ? Colors.black : Colors.white),
        systemNavigationBarContrastEnforced: false,
        systemNavigationBarIconBrightness: darkMode ? Brightness.light : Brightness.dark,
      ),
    );
  } else {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarBrightness: brightness, // iOS
        statusBarColor: Colors.transparent, // Not relevant to this issue
      ),
    );
  }
}

extension ThemeDataExt on ThemeData {
  /// This is the actual [cardColor] being used.
  Color get cardColorWithElevation {
    return cardColor;
  }
}

extension ColorSchemeExt on ColorScheme {
  Color get warning {
    return IosColors.orange;
  }

  Color? get secondaryContainerIfDark {
    return brightness == Brightness.dark ? secondaryContainer : null;
  }

  Color? get onSecondaryContainerIfDark {
    return brightness == Brightness.dark ? onSecondaryContainer : null;
  }
}

extension InputDecorationThemeExt on InputDecorationThemeData {
  BorderRadius get borderRadius => BorderRadius.circular(10);
}

ColorScheme _determineColorScheme(ColorMode mode, Color customColor, Brightness brightness, DynamicColors? dynamicColors) {
  final dark = brightness == Brightness.dark;
  final accent = switch (mode) {
    ColorMode.custom => customColor,

    _ => dark ? IosColors.blueDark : IosColors.blueLight,
  };

  final page = dark ? IosColors.groupedBgDark : IosColors.groupedBgLight;
  final cell = dark ? IosColors.cellDark : IosColors.cellLight;
  final fill = dark ? IosColors.fillDark : IosColors.fillLight;
  final label = dark ? Colors.white : Colors.black;
  final secondaryLabel = dark ? IosColors.secondaryLabelDark : IosColors.secondaryLabelLight;
  final separator = dark ? IosColors.separatorDark : IosColors.separatorLight;

  return ColorScheme(
    brightness: brightness,
    primary: accent,
    onPrimary: Colors.white,
    primaryContainer: accent.withValues(alpha: dark ? 0.28 : 0.14),
    onPrimaryContainer: accent,
    secondary: accent,
    onSecondary: Colors.white,
    secondaryContainer: fill,
    onSecondaryContainer: label,
    tertiary: IosColors.green,
    onTertiary: Colors.white,
    tertiaryContainer: IosColors.green.withValues(alpha: 0.18),
    onTertiaryContainer: label,
    error: IosColors.red,
    onError: Colors.white,
    errorContainer: IosColors.red.withValues(alpha: 0.15),
    onErrorContainer: IosColors.red,
    surface: page,
    onSurface: label,
    onSurfaceVariant: secondaryLabel,
    surfaceContainerLowest: cell,
    surfaceContainerLow: cell,
    surfaceContainer: cell,
    surfaceContainerHigh: dark ? const Color(0xFF2C2C2E) : Colors.white,
    surfaceContainerHighest: fill,
    surfaceTint: Colors.transparent,
    outline: secondaryLabel.withValues(alpha: 0.6),
    outlineVariant: separator,
    shadow: Colors.black,
    scrim: Colors.black54,
    inverseSurface: dark ? Colors.white : const Color(0xFF1C1C1E),
    onInverseSurface: dark ? Colors.black : Colors.white,
    inversePrimary: accent,
  );
}
