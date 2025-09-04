// screens/home_screen.dart
import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../widgets/custom_button.dart';
import 'category_screen.dart';
import 'about_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 60),
            Image.asset(
              'assets/images/talk_logo.png',
              height: 220,
              fit: BoxFit.contain,
            ),
            Spacer(),
            CustomButton(
              title: 'Start',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CategoryScreen()),
              ),
            ),
            CustomButton(
              title: 'About',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AboutScreen()),
                );
              },
            ),
            CustomButton(
              title: 'Settings',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingsScreen()),
                );
              },
            ),
            SizedBox(height: 100), // Konting space sa ilalim
          ],
        ),
      ),
    );
  }
}

