import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/theme_provider.dart';
import '../../widgets/app_background.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();
    final isDark = theme.mode == ThemeMode.dark;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: const Text('Settings')),
      body: AppBackground(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
          children: [
            Card(
              child: ListTile(
                leading: const Icon(Icons.dark_mode_outlined),
                title: const Text('Theme'),
                subtitle: Text(isDark ? 'Dark' : 'Light'),
                trailing: Switch(
                  value: isDark,
                  onChanged: (_) => context.read<ThemeProvider>().toggleDark(),
                ),
                onTap: () => context.read<ThemeProvider>().toggleDark(),
              ),
            ),

            const SizedBox(height: 12),

            Card(
              child: SwitchListTile(
                value: true,
                onChanged: (_) {},
                title: const Text('Notifications'),
                secondary: const Icon(Icons.notifications_outlined),
              ),
            ),

            const SizedBox(height: 12),

            Card(
              child: ListTile(
                leading: const Icon(Icons.info_outline_rounded),
                title: const Text('App Version'),
                subtitle: const Text('1.0.0'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
