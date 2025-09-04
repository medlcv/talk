import 'package:flutter/material.dart';
import '../core/theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
        centerTitle: true,
        backgroundColor: AppTheme.primary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
          color: Colors.white,
        ),
      ),
      body: Container(
        color: AppTheme.background,
        padding: const EdgeInsets.all(24),
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome to Talk!',
                style: AppTheme.titleStyle.copyWith(fontSize: 26),
              ),
              const SizedBox(height: 20),
              Text(
                'Talk is a fun and engaging app designed to help you connect '
                'with friends, family, workmates, couples, and even new acquaintances '
                'through interesting questions and activities.',
                style: AppTheme.cardTextStyle.copyWith(fontSize: 18),
              ),
              const SizedBox(height: 16),
              Text(
                'Features:',
                style: AppTheme.cardTitleStyle,
              ),
              const SizedBox(height: 8),
              Text(
                '• Multiple game modes like Turn-Based, Open Mic, Game Mode, Connection Booster, Dirty Mode, and more.\n'
                '• Different categories including Friends, Family, Workmates, Couples, and Random (New Friends).\n'
                '• Surprise Me mode to challenge you with random questions from any category or mode.\n'
                '• Easy navigation and swipe gestures to move between questions.\n'
                '• Designed with a friendly and colorful UI for great user experience.',
                style: AppTheme.cardTextStyle,
              ),
              const SizedBox(height: 16),
              Text(
                'How to Play:',
                style: AppTheme.cardTitleStyle,
              ),
              const SizedBox(height: 8),
              Text(
                '1. Choose a category that fits your group.\n'
                '2. Pick a game mode that suits your mood or occasion.\n'
                '3. Read and answer fun and thought-provoking questions.\n'
                '4. Use the swipe gesture or button to see the next question.\n'
                '5. Enjoy and strengthen your relationships!',
                style: AppTheme.cardTextStyle,
              ),
              const SizedBox(height: 24),
              Center(
                child: Text(
                  'Thank you for choosing Talk. Lets Talk. For Real! Have fun connecting!',
                  style: AppTheme.cardTextStyle.copyWith(
                    fontStyle: FontStyle.italic,
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
