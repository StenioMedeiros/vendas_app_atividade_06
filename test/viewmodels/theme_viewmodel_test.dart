import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vendas_app/src/features/theme/theme_viewmodel.dart';

void main() {
  group('ThemeViewModel', () {
    test('starts with the light theme', () {
      final viewModel = ThemeViewModel();

      expect(viewModel.isDarkMode, isFalse);
      expect(viewModel.themeMode, ThemeMode.light);
    });

    test('notifies listeners when the theme preference changes', () {
      final viewModel = ThemeViewModel();
      var notifications = 0;
      viewModel.addListener(() => notifications++);

      viewModel.setDarkMode(true);

      expect(viewModel.isDarkMode, isTrue);
      expect(viewModel.themeMode, ThemeMode.dark);
      expect(notifications, 1);
    });

    test('does not notify when the selected preference is unchanged', () {
      final viewModel = ThemeViewModel();
      var notifications = 0;
      viewModel.addListener(() => notifications++);

      viewModel.setDarkMode(false);

      expect(notifications, 0);
    });
  });
}
