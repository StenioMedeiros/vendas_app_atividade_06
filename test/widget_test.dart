import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:vendas_app/src/app.dart';
import 'package:vendas_app/src/features/home/home_page.dart';

void main() {
  testWidgets('App initialization test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const App());

    expect(find.byType(HomePage), findsOneWidget);
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.light,
    );

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pump(const Duration(milliseconds: 500));

    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
      isFalse,
    );

    final themeSwitch = tester.widget<SwitchListTile>(
      find.byType(SwitchListTile),
    );
    themeSwitch.onChanged!(true);
    await tester.pump(const Duration(milliseconds: 500));

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );
    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
      isTrue,
    );

    Navigator.of(tester.element(find.byType(HomePage))).pushNamed('/clients');
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Clientes'), findsOneWidget);
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );
  });
}
