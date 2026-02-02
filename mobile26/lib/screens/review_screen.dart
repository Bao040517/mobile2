import 'package:flutter/material.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? Colors.black : Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: isDarkMode ? Colors.black : Colors.white,
        elevation: 0,
        title: Column(
          children: [
            const Text('Ôn tập', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(
              'Luyện tập và củng cố những gì bạn đã học',
              style: TextStyle(fontSize: 14, color: Colors.grey[500]),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildStatsSection(),
            const SizedBox(height: 32),
            _buildReviewItemsList(),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsSection() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1, // Make cards square
      children: const [
        _ReviewStatCard(
          label: 'Chính tả',
          count: 0,
          icon: Icons.edit_note_rounded,
          iconColor: Color(0xFF3B82F6),
          isPrimary: true,
        ),
        _ReviewStatCard(
          label: 'Luyện nói',
          count: 3,
          icon: Icons.mic_rounded,
          iconColor: Color(0xFF22C55E),
        ),
      ],
    );
  }

  Widget _buildReviewItemsList() {
    return Column(
      children: const [
         _ReviewItemRow(text: 'At 14, we say, "I have lots of trouble with my mom."' ),
         _ReviewItemRow(text: 'At 30, we say, "Mom, you were right."' ),
         _ReviewItemRow(text: 'At 70, we say, "I would give up EVERYTHING for my mom to be her..."', isUppercase: true),
      ],
    );
  }
}

// Helper widget for the top statistics cards
class _ReviewStatCard extends StatelessWidget {
  final String label;
  final int count;
  final IconData icon;
  final Color iconColor;
  final bool isPrimary;

  const _ReviewStatCard({
    required this.label,
    required this.count,
    required this.icon,
    required this.iconColor,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF121212) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isPrimary ? iconColor : (isDarkMode ? const Color(0xFF333333) : Colors.grey[200]!),
          width: isPrimary ? 2 : 1,
        ),
        boxShadow: isPrimary ? [
          BoxShadow(
            color: iconColor.withOpacity(0.15),
            blurRadius: 15,
            offset: const Offset(0, 5),
          )
        ] : [],
      ),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 48, 
            height: 48,
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: iconColor.withOpacity(0.1),
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          Text(label, style: TextStyle(color: Colors.grey[400], fontSize: 14)),
          const SizedBox(height: 4),
          Text(count.toString(), style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// Helper widget for the list items
class _ReviewItemRow extends StatelessWidget {
  final String text;
  final bool isUppercase;

  const _ReviewItemRow({required this.text, this.isUppercase = false});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Container(
         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isDarkMode ? const Color(0xFF121212) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isDarkMode ? const Color(0xFF333333) : Colors.grey[200]!),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF22C55E).withOpacity(0.1),
              ),
              child: const Icon(Icons.mic_rounded, color: Color(0xFF22C55E), size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                isUppercase ? text.toUpperCase() : text,
                style: const TextStyle(fontSize: 15, height: 1.4),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right_rounded, color: Colors.grey[600]),
          ],
        ),
      ),
    );
  }
}
