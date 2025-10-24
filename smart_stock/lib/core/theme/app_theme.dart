import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppThemeData {
  final ThemeData light;
  final ThemeData dark;
  const AppThemeData({required this.light, required this.dark});
}

final appThemeProvider = Provider<AppThemeData>((ref) {
  final light = FlexThemeData.light(
    scheme: FlexScheme.blueM3,
    useMaterial3: true,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    surfaceMode: FlexSurfaceMode.levelSurfacesLowScaffold,
    blendLevel: 9,
    subThemesData: const FlexSubThemesData(
      interactionEffects: true,
      tintedDisabledControls: true,
      blendOnLevel: 10,
      textButtonRadius: 12,
      elevatedButtonRadius: 12,
      outlinedButtonRadius: 12,
      inputDecoratorBorderType: FlexInputBorderType.outline,
      inputDecoratorRadius: 12,
    ),
  );

  final dark = FlexThemeData.dark(
    scheme: FlexScheme.blueM3,
    useMaterial3: true,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    surfaceMode: FlexSurfaceMode.levelSurfacesLowScaffold,
    blendLevel: 15,
    subThemesData: const FlexSubThemesData(
      interactionEffects: true,
      tintedDisabledControls: true,
      blendOnLevel: 20,
      textButtonRadius: 12,
      elevatedButtonRadius: 12,
      outlinedButtonRadius: 12,
      inputDecoratorBorderType: FlexInputBorderType.outline,
      inputDecoratorRadius: 12,
    ),
  );

  return AppThemeData(light: light, dark: dark);
});
