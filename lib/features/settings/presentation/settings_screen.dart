import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppLabColors>()!;
    return Scaffold(
      appBar: AppBar(
        title: Text('Ajustes', style: Theme.of(context).textTheme.titleLarge),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Preferencias',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Personaliza la apariencia del laboratorio.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          Card(
            child: SwitchListTile(
              value: isDark,
              onChanged: onThemeChanged,
              secondary: Icon(
                isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
                color: colors.accentPrimary,
              ),
              title: const Text('Tema oscuro'),
              subtitle: Text(isDark ? 'Dark IDE' : 'Paper Lab'),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Flutter UI Lab',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 6),
          Text(
            'Catálogo inicial · 6 componentes · Material 3',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
