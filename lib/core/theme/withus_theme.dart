import 'package:flutter/material.dart';

/// WithUs Option D Design System (100% unified with withus-frontend)
class WithusColors {
  WithusColors._();

  static const Color canvas = Color(0xFFFAFAFA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF4F4F6);
  static const Color border = Color(0xFFE8E8EC);

  static const Color ink = Color(0xFF141417);
  static const Color inkSecondary = Color(0xFF5C5C66);
  static const Color inkMuted = Color(0xFF8A8A94);

  static const Color sunsetStart = Color(0xFFFF6B57);
  static const Color sunsetMid = Color(0xFFF05465);
  static const Color sunsetEnd = Color(0xFFE13A7A);

  static const Color roseSoft = Color(0xFFFFF1F2);
  static const Color roseBorder = Color(0xFFF5D6DA);

  static const LinearGradient sunsetGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [sunsetStart, sunsetMid, sunsetEnd],
    stops: [0.0, 0.52, 1.0],
  );
}

class WithusTheme {
  WithusTheme._();

  static ThemeData get light {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: WithusColors.canvas,
      colorScheme: const ColorScheme.light(
        primary: WithusColors.ink,
        secondary: WithusColors.sunsetMid,
        surface: WithusColors.surface,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: WithusColors.ink,
        outline: WithusColors.border,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: WithusColors.canvas,
        foregroundColor: WithusColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        color: WithusColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: WithusColors.border),
        ),
        margin: EdgeInsets.zero,
      ),
      dividerTheme: const DividerThemeData(
        color: WithusColors.border,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: WithusColors.surfaceMuted,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: WithusColors.sunsetMid, width: 1.5),
        ),
      ),
    );
  }
}

/// Reusable Option D Sunset CTA Button
class SunsetButton extends StatelessWidget {
  const SunsetButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.padding = const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: WithusColors.sunsetGradient,
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: WithusColors.sunsetMid.withValues(alpha: 0.35),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: onPressed,
          child: Padding(
            padding: padding,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 16, color: Colors.white),
                  const SizedBox(width: 6),
                ],
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
