import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../features/catalog/domain/catalog_component.dart';
import '../features/catalog/presentation/catalog_screen.dart';
import '../features/settings/presentation/settings_screen.dart';

class FlutterUiLabApp extends StatefulWidget {
  const FlutterUiLabApp({super.key});
  @override
  State<FlutterUiLabApp> createState() => _FlutterUiLabAppState();
}

class _FlutterUiLabAppState extends State<FlutterUiLabApp> {
  ThemeMode _mode = ThemeMode.dark;
  final Set<String> _saved = {};
  void _toggleSaved(CatalogComponent item) => setState(() {
    if (!_saved.add(item.name)) _saved.remove(item.name);
  });
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Flutter UI Lab',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light(),
    darkTheme: AppTheme.dark(),
    themeMode: _mode,
    home: _AppShell(
      mode: _mode,
      saved: _saved,
      onToggleSaved: _toggleSaved,
      onThemeChanged: (dark) =>
          setState(() => _mode = dark ? ThemeMode.dark : ThemeMode.light),
    ),
  );
}

class _AppShell extends StatefulWidget {
  const _AppShell({
    required this.mode,
    required this.saved,
    required this.onToggleSaved,
    required this.onThemeChanged,
  });
  final ThemeMode mode;
  final Set<String> saved;
  final ValueChanged<CatalogComponent> onToggleSaved;
  final ValueChanged<bool> onThemeChanged;
  @override
  State<_AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<_AppShell> {
  int _index = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      CatalogScreen(saved: widget.saved, onToggleSaved: widget.onToggleSaved),
      CatalogScreen(
        saved: widget.saved,
        onToggleSaved: widget.onToggleSaved,
        savedOnly: true,
      ),
      SettingsScreen(
        isDark: widget.mode == ThemeMode.dark,
        onThemeChanged: widget.onThemeChanged,
      ),
    ];
    final wide = MediaQuery.sizeOf(context).width >= 600;
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            if (wide)
              NavigationRail(
                selectedIndex: _index,
                onDestinationSelected: (i) => setState(() => _index = i),
                labelType: NavigationRailLabelType.all,
                destinations: const [
                  NavigationRailDestination(
                    icon: Icon(Icons.grid_view_rounded),
                    label: Text('Explorar'),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.bookmark_border_rounded),
                    label: Text('Guardados'),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.tune_rounded),
                    label: Text('Ajustes'),
                  ),
                ],
              ),
            Expanded(
              child: IndexedStack(index: _index, children: pages),
            ),
          ],
        ),
      ),
      bottomNavigationBar: wide
          ? null
          : NavigationBar(
              selectedIndex: _index,
              onDestinationSelected: (i) => setState(() => _index = i),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.grid_view_rounded),
                  label: 'Explorar',
                ),
                NavigationDestination(
                  icon: Icon(Icons.bookmark_border_rounded),
                  label: 'Guardados',
                ),
                NavigationDestination(
                  icon: Icon(Icons.tune_rounded),
                  label: 'Ajustes',
                ),
              ],
            ),
    );
  }
}
