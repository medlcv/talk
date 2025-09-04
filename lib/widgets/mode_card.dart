import 'package:flutter/material.dart';
import '../core/theme.dart';

class ModeCard extends StatelessWidget {
  final String label;
  final String description;
  final VoidCallback onTap;

  const ModeCard({
    Key? key,
    required this.label,
    required this.description,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1C1C3A),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        onTap: onTap,
        title: Text(label, style: AppTheme.cardTitleStyle),
        subtitle: Text(description, style: AppTheme.cardSubtitleStyle),
        trailing: Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 18),
      ),
    );
  }
}
