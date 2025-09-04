// widgets/category_card.dart
import 'package:flutter/material.dart';
import '../core/theme.dart';

class CategoryCard extends StatelessWidget {
  final String emoji;
  final String label;
  final VoidCallback onTap;

  const CategoryCard({
    required this.emoji,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: AppTheme.cardBackground,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.borderRadius),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
          child: Row(
            children: [
              Text(emoji, style: TextStyle(fontSize: 24)),
              SizedBox(width: 16),
              Text(label, style: AppTheme.cardTextStyle),
            ],
          ),
        ),
      ),
    );
  }
}
