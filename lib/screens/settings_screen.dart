import 'package:flutter/material.dart';
import '../core/theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkMode = false;
  bool _soundEffects = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
        backgroundColor: AppTheme.primary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        color: AppTheme.background,
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Text('Preferences', style: AppTheme.titleStyle),
            const SizedBox(height: 20),

            SwitchListTile(
              title: Text(
                'Enable Notifications',
                style: const TextStyle(color: Colors.white),
              ),
              activeColor: AppTheme.accent,
              value: _notificationsEnabled,
              onChanged: (val) {
                setState(() {
                  _notificationsEnabled = val;
                });
              },
              secondary: const Icon(Icons.notifications, color: Colors.white),
            ),

            SwitchListTile(
              title: Text(
                'Dark Mode',
                style: const TextStyle(color: Colors.white),
              ),
              activeColor: AppTheme.accent,
              value: _darkMode,
              onChanged: (val) {
                setState(() {
                  _darkMode = val;
                  // TODO: Implement actual theme switching if needed
                });
              },
              secondary: const Icon(Icons.dark_mode, color: Colors.white),
            ),

            SwitchListTile(
              title: Text(
                'Sound Effects',
                style: const TextStyle(color: Colors.white),
              ),
              activeColor: AppTheme.accent,
              value: _soundEffects,
              onChanged: (val) {
                setState(() {
                  _soundEffects = val;
                });
              },
              secondary: const Icon(Icons.volume_up, color: Colors.white),
            ),

            const Divider(color: Colors.white54, height: 40),

            ListTile(
              leading: const Icon(Icons.info, color: Colors.white),
              title: const Text(
                'App Version',
                style: TextStyle(color: Colors.white),
              ),
              subtitle: const Text('1.0.0', style: TextStyle(color: Colors.white70)),
              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationName: 'Talk - Lets talk. For Real.',
                  applicationVersion: '1.0.0',
                  applicationIcon: Icon(Icons.chat_bubble, color: AppTheme.accent, size: 40),
                  children: [
                    const Text(
                      'A fun app to connect with your friends and loved ones through questions and games.',
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
