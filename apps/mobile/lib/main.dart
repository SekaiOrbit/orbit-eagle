import 'package:flutter/material.dart';

import 'models/connection.dart';
import 'screens/add_connection_screen.dart';
import 'screens/connections_screen.dart';
import 'screens/request_screen.dart';
import 'screens/settings_screen.dart';
import 'src/rust/api.dart' as rust_api;
import 'src/rust/frb_generated.dart';
import 'storage/connection_store.dart';
import 'theme/eagle_theme.dart';
import 'widgets/floating_nav.dart';

typedef RequestExecutor = Future<RequestResponseData> Function(
  String baseUrl,
  String path,
  String method,
  String token,
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await RustLib.init();
  runApp(const OrbitEagleApp());
}

Future<RequestResponseData> _rustExecuteRequest(
  String baseUrl,
  String path,
  String method,
  String token,
) async {
  final res = await rust_api.executeRequest(
    baseUrl: baseUrl,
    path: path,
    method: method,
    token: token,
  );
  return RequestResponseData(
    ok: res.ok,
    statusCode: res.statusCode,
    elapsedMs: res.elapsedMs.toInt(),
    body: res.body,
    error: res.error,
  );
}

class OrbitEagleApp extends StatefulWidget {
  const OrbitEagleApp({
    super.key,
    this.coreVersionProvider,
    this.store,
    this.requestExecutor,
  });

  final String Function()? coreVersionProvider;
  final ConnectionStore? store;
  final RequestExecutor? requestExecutor;

  @override
  State<OrbitEagleApp> createState() => _OrbitEagleAppState();
}

class _OrbitEagleAppState extends State<OrbitEagleApp> {
  late final ConnectionStore _store = widget.store ?? DeviceConnectionStore();
  late final RequestExecutor _executor =
      widget.requestExecutor ?? _rustExecuteRequest;
  late final String _coreVersion =
      (widget.coreVersionProvider ?? rust_api.coreVersion)();

  ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;
  List<ServiceConnection> _connections = const [];
  bool _loading = true;
  String? _loadError;

  static const _navItems = [
    FloatingNavItem(icon: Icons.hub_outlined, label: 'Connections'),
    FloatingNavItem(icon: Icons.settings_outlined, label: 'Settings'),
  ];

  @override
  void initState() {
    super.initState();
    _loadInitial();
  }

  Future<void> _loadInitial() async {
    setState(() {
      _loading = true;
      _loadError = null;
    });
    try {
      final mode = await _store.loadThemeMode();
      final conns = await _store.loadConnections();
      if (!mounted) return;
      setState(() {
        _themeMode = mode;
        _connections = conns;
        _loading = false;
      });
    } catch (err) {
      if (!mounted) return;
      setState(() {
        _loadError = err.toString();
        _loading = false;
      });
    }
  }

  Future<void> _addConnection(BuildContext navContext) async {
    final input = await Navigator.of(navContext).push<NewConnectionInput>(
      MaterialPageRoute(builder: (_) => const AddConnectionScreen()),
    );
    if (input == null) return;
    final conn = createConnectionFromInput(input);
    await _store.writeToken(conn.id, input.token);
    final updated = [conn, ..._connections];
    await _store.saveConnections(updated);
    if (!mounted) return;
    setState(() => _connections = updated);
  }

  Future<void> _deleteConnection(ServiceConnection conn) async {
    await _store.deleteToken(conn.id);
    final updated = _connections.where((c) => c.id != conn.id).toList();
    await _store.saveConnections(updated);
    if (!mounted) return;
    setState(() => _connections = updated);
  }

  Future<void> _openConnection(BuildContext navContext, ServiceConnection conn) async {
    await Navigator.of(navContext).push<void>(
      MaterialPageRoute(
        builder: (_) => RequestScreen(
          connection: conn,
          onExecute: (c, path, method) async {
            final token = await _store.readToken(c.id);
            return _executor(c.baseUrl, path, method, token);
          },
          onResult: (res) async {
            final nowMs = DateTime.now().millisecondsSinceEpoch;
            final updatedConn = conn.copyWith(
              lastStatusCode: res.statusCode > 0 ? res.statusCode : conn.lastStatusCode,
              lastElapsedMs: res.elapsedMs,
              lastCheckedAtMs: nowMs,
              lastError: res.error.isNotEmpty ? res.error : null,
              clearLastError: res.error.isEmpty,
            );
            final updatedList = _connections
                .map((c) => c.id == conn.id ? updatedConn : c)
                .toList();
            await _store.saveConnections(updatedList);
            if (mounted) {
              setState(() => _connections = updatedList);
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Orbit Eagle',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: buildEagleThemeData(EagleTheme.light, Brightness.light),
      darkTheme: buildEagleThemeData(EagleTheme.dark, Brightness.dark),
      home: Builder(
        builder: (homeContext) {
          return LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 600;
              final body = _selectedIndex == 0
                  ? ConnectionsScreen(
                      connections: _connections,
                      loading: _loading,
                      error: _loadError,
                      onRetryLoad: _loadInitial,
                      onAddConnection: () => _addConnection(homeContext),
                      onOpenConnection: (c) => _openConnection(homeContext, c),
                      onDeleteConnection: _deleteConnection,
                    )
                  : SettingsScreen(
                      themeMode: _themeMode,
                      onThemeModeChanged: (mode) async {
                        setState(() => _themeMode = mode);
                        await _store.saveThemeMode(mode);
                      },
                      coreVersion: _coreVersion,
                    );

              if (isWide) {
                final t = context.eagle;
                return Scaffold(
                  body: SafeArea(
                    child: Row(
                      children: [
                        NavigationRail(
                          backgroundColor: t.surface,
                          selectedIndex: _selectedIndex,
                          onDestinationSelected: (i) {
                            setState(() => _selectedIndex = i);
                          },
                          labelType: NavigationRailLabelType.all,
                          destinations: [
                            for (final item in _navItems)
                              NavigationRailDestination(
                                icon: Icon(item.icon),
                                label: Text(item.label),
                              ),
                          ],
                        ),
                        Expanded(
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 1200),
                              child: body,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return Scaffold(
                body: SafeArea(
                  bottom: false,
                  child: Stack(
                    children: [
                      Positioned.fill(child: body),
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: FloatingNav(
                          items: _navItems,
                          selectedIndex: _selectedIndex,
                          onSelected: (i) {
                            setState(() => _selectedIndex = i);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
