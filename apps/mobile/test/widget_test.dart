import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:orbit_eagle/main.dart';
import 'package:orbit_eagle/models/connection.dart';
import 'package:orbit_eagle/storage/connection_store.dart';

class _MemoryConnectionStore implements ConnectionStore {
  ThemeMode _mode = ThemeMode.system;
  List<ServiceConnection> _connections = [];
  final Map<String, String> _tokens = {};

  @override
  Future<ThemeMode> loadThemeMode() async => _mode;

  @override
  Future<void> saveThemeMode(ThemeMode mode) async => _mode = mode;

  @override
  Future<List<ServiceConnection>> loadConnections() async => _connections;

  @override
  Future<void> saveConnections(List<ServiceConnection> items) async {
    _connections = items;
  }

  @override
  Future<String> readToken(String connectionId) async =>
      _tokens[connectionId] ?? '';

  @override
  Future<void> writeToken(String connectionId, String token) async {
    _tokens[connectionId] = token;
  }

  @override
  Future<void> deleteToken(String connectionId) async {
    _tokens.remove(connectionId);
  }
}

void main() {
  testWidgets('adds connection, runs request, and switches theme in Settings', (tester) async {
    final store = _MemoryConnectionStore();

    await tester.pumpWidget(
      OrbitEagleApp(
        coreVersionProvider: () => '0.1.0',
        store: store,
        requestExecutor: (baseUrl, path, method, token) async {
          return const RequestResponseData(
            ok: true,
            statusCode: 200,
            elapsedMs: 42,
            body: '{\n  "ok": true\n}',
            error: '',
          );
        },
      ),
    );
    await tester.pumpAndSettle();

    // Empty Connections state
    expect(find.text('Add connection'), findsOneWidget);

    // Add a connection
    await tester.tap(find.text('Add connection'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'Demo Service');
    await tester.enterText(find.byType(TextField).at(1), 'https://example.invalid');
    await tester.enterText(find.byType(TextField).at(2), 'secret-token');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Demo Service'), findsOneWidget);
    expect(find.text('example.invalid'), findsOneWidget);

    // Open connection and run request
    await tester.tap(find.text('Demo Service'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Run'));
    await tester.pumpAndSettle();

    expect(find.text('200 OK'), findsOneWidget);
    expect(find.text('42 ms'), findsOneWidget);
    expect(find.textContaining('"ok": true'), findsOneWidget);

    // Back to Connections, then switch to Settings
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Core version'), findsOneWidget);
    expect(find.text('0.1.0'), findsOneWidget);

    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.themeMode, ThemeMode.dark);
  });
}
