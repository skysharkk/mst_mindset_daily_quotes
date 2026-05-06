import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mst_mindset_daily_quotes/core/theme/app_theme.dart';

void main() {
  test('initTheme configures the Mindset Material 3 theme', () {
    final theme = AppTheme.initTheme();

    expect(theme.useMaterial3, isTrue);
    expect(theme.scaffoldBackgroundColor, const Color(0xFFF7F3EA));
    expect(theme.colorScheme.primary, const Color(0xFF006B5B));
    expect(theme.colorScheme.secondary, const Color(0xFF8B5E34));
    expect(theme.appBarTheme.centerTitle, isTrue);
    expect(theme.cardTheme.elevation, 0);
    expect(theme.filledButtonTheme.style, isNotNull);
    expect(theme.textTheme.headlineMedium?.fontWeight, FontWeight.w700);
  });
}
