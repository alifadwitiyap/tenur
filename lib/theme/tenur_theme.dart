import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TenurColors {
  static const canvas = Color(0xFFF7F5F0),
      surface = Color(0xFFFFFFFF),
      subtle = Color(0xFFEFECE6),
      border = Color(0xFFE2DDD5),
      ink = Color(0xFF1C1917),
      secondary = Color(0xFF57534E),
      muted = Color(0xFF8C857B),
      pine = Color(0xFF2D5A43),
      pineSoft = Color(0xFFE6F0EB),
      brass = Color(0xFFB47B2B),
      brassSoft = Color(0xFFF7EFE1),
      terracotta = Color(0xFFB84A39),
      terracottaSoft = Color(0xFFF8E9E6),
      slate = Color(0xFF64748B);
  static const darkCanvas = Color(0xFF141311),
      darkSurface = Color(0xFF1E1C19),
      darkSubtle = Color(0xFF272420),
      darkBorder = Color(0xFF332F2A),
      darkInk = Color(0xFFF4F1EA),
      darkSecondary = Color(0xFFB5AFA6),
      darkMuted = Color(0xFF7E7870),
      darkPine = Color(0xFF4E9470),
      darkPineSoft = Color(0xFF1E3328),
      darkBrass = Color(0xFFDDA148),
      darkBrassSoft = Color(0xFF362916),
      darkTerracotta = Color(0xFFDF6D5B),
      darkTerracottaSoft = Color(0xFF381E1A),
      darkSlate = Color(0xFF94A3B8);
}

class TenurTheme {
  static ThemeData light() => _theme(false);
  static ThemeData dark() => _theme(true);
  static ThemeData _theme(bool dark) {
    final c = dark ? TenurColors.darkInk : TenurColors.ink;
    final base = ThemeData(
        useMaterial3: false,
        brightness: dark ? Brightness.dark : Brightness.light,
        scaffoldBackgroundColor:
            dark ? TenurColors.darkCanvas : TenurColors.canvas,
        colorScheme: ColorScheme.fromSeed(
            seedColor: dark ? TenurColors.darkPine : TenurColors.pine,
            brightness: dark ? Brightness.dark : Brightness.light));
    final text = GoogleFonts.plusJakartaSansTextTheme(base.textTheme)
        .apply(bodyColor: c, displayColor: c);
    return base.copyWith(
        textTheme: text.copyWith(
            titleLarge: text.titleLarge
                ?.copyWith(fontSize: 22, fontWeight: FontWeight.w700),
            titleMedium: text.titleMedium
                ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
            bodyMedium: text.bodyMedium?.copyWith(fontSize: 14),
            labelMedium: text.labelMedium
                ?.copyWith(fontSize: 12, fontWeight: FontWeight.w500)),
        cardTheme: CardTheme(
            color: dark ? TenurColors.darkSurface : TenurColors.surface,
            elevation: 0,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(
                    color:
                        dark ? TenurColors.darkBorder : TenurColors.border))));
  }

  static TextStyle metric(double size, {Color? color}) =>
      GoogleFonts.ibmPlexMono(
          fontSize: size,
          fontWeight: FontWeight.w600,
          color: color,
          fontFeatures: const [FontFeature.tabularFigures()]);
}
