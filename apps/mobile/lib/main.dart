import 'package:flutter/material.dart';

import 'screens/connections_screen.dart';
import 'screens/settings_screen.dart';
import 'src/rust/api.dart' as rust_api;
import 'src/rust/frb_generated.dart';
import 'theme/eagle_theme.dart';
import 'widgets/floating_nav.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await RustLib.init();
  runApp(const OrbitEagleApp());
}

class OrbitEagleApp extends StatefulWidget {
  const OrbitEagleApp({
    super.key,
    this.coreVersionProvider,
  });

  final String Function()? coreVersionProvider;

  @override
  State<OrbitEagleApp> createState() => _OrbitEagleAppState();
}

class _OrbitEagleAppState extends State<OrbitEagleApp> {
  ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;

  late final String _coreVersion =
      (widget.coreVersionProvider ?? rust_api.coreVersion)();

  static const _navItems = [
    FloatingNavItem(icon: Icons.hub_outlined, label: 'Connections'),
    FloatingNavItem(icon: Icons.settings_outlined, label: 'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Orbit Eagle',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: buildEagleThemeData(EagleTheme.light, Brightness.light),
      darkTheme: buildEagleThemeData(EagleTheme.dark, Brightness.dark),
      home: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 600;
          final body = _selectedIndex == 0
              ? const ConnectionsScreen()
              : SettingsScreen(
                  themeMode: _themeMode,
                  onThemeModeChanged: (mode) {
                    setState(() => _themeMode = mode);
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
      ),
    );
  }
}
