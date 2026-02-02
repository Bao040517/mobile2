import 'package:flutter/material.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final String allText;
  final VoidCallback onViewAll;

  const SectionHeader({
    super.key,
    required this.title,
    required this.allText,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          TextButton(
            onPressed: onViewAll,
            child: Row(
              children: [
                Text(allText, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                const Icon(Icons.chevron_right, size: 16, color: Colors.grey),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
