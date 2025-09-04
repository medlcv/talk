// screens/mode_screen.dart
import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../core/constants.dart';
import '../widgets/mode_card.dart';
import 'game_screen.dart';

class ModeScreen extends StatelessWidget {
  final String category;

  const ModeScreen({Key? key, required this.category}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Mode',
              style: AppTheme.titleStyle,
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: modeList.length,
                itemBuilder: (context, index) {
                  final mode = modeList[index];
                  return ModeCard(
                    label: mode['label']!,
                    description: mode['description']!,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => GameScreen(
                            mode: mode['label']!,
                            category: category,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
