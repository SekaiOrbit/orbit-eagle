import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:orbit_eagle/main.dart';

void main() {
  testWidgets('navigates between Connections and Settings, switches theme, and shows core version', (tester) async {
    await tester.pumpWidget(
      OrbitEagleApp(coreVersionProvider: () => '0.1.0'),
    );

    expect(find.text('Connections'), findsWidgets);
    expect(find.text('No connections yet'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsWidgets);
    expect(find.text('Core version'), findsOneWidget);
    expect(find.text('0.1.0'), findsOneWidget);

    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.themeMode, ThemeMode.dark);
  });
}
