import 'package:flutter/material.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDarkMode ? const Color(0xFF121212) : Colors.white;
    final borderColor = isDarkMode ? const Color(0xFF333333) : Colors.grey[200]!;

    return Scaffold(
      backgroundColor: isDarkMode ? Colors.black : const Color(0xFFF9FAFB),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: isDarkMode ? Colors.black : const Color(0xFFF9FAFB),
        elevation: 0,
        title: const Text('Tiến độ bài học', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildStatsGrid(isDarkMode),
            const SizedBox(height: 24),
            _buildLessonList(cardColor, borderColor),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsGrid(bool isDarkMode) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1,
      children: [
        _StatCard(
          label: 'Đang học',
          count: 2,
          icon: Icons.schedule_rounded,
          iconColor: const Color(0xFF3B82F6),
          isPrimary: true,
          isDarkMode: isDarkMode,
        ),
        _StatCard(
          label: 'Đã hoàn thành',
          count: 0,
          icon: Icons.check_circle_rounded,
          iconColor: const Color(0xFF22C55E),
          isDarkMode: isDarkMode,
        ),
      ],
    );
  }

  Widget _buildLessonList(Color cardColor, Color borderColor) {
    return Column(
      children: [
        _LessonCard(
          cardColor: cardColor,
          borderColor: borderColor,
          imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDlPLrb_djlW7DouCYCE69sgfEixMq784rkdhNE5SI7BQWTGe64biAD3vLXlLdffTgtO67k7pWH_hctXUKbIVT2o0bjB5g6UNtqj6nsqx1DrRHiKIzh1vC1w-CbL7h6Oc-vkDcO3s5WBcSPLty-apActTsCDg-ArtWUdON30LkwMGohwg8lcWli6OvUA9TXoG3G22jrCiGZRqQGTiZgkve4qdihB8D8a5Fd3lQG2Hmsx4rptWZCe9wV-anUSZyPu3_QaMMuy50F6A',
          level: 'A2',
          title: 'Love mom',
        ),
        const SizedBox(height: 12),
        _LessonCard(
          cardColor: cardColor,
          borderColor: borderColor,
          imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCIH2PK_Tmqvj9PRpWGbYplm71qzJj4tZXOsVyoprG-WyVEkM1NJ1_FOhAWA9_csoL78T3I11a4B8zKetaSfkEWwMX1Juu5XExh-YSL-7KF5a-rKX7wS1IraL-bn5OVamDm5o59091bwsQMR7Be49qNxzNoNgTx1QxWnbdW6rzXm5va7YB7Dr3tBdYnkGnuxmob34Q6fdHbVJ-Y2k5R5JWGz72DaDXbYyRiXYRy-f1LDuU-eqxb7Ukv1GKlnJUlKcgtUtSAdKjiTg',
          level: 'A2',
          title: 'Consonant 24 - /r/',
          overlay: const Text('/r/', style: TextStyle(color: Colors.white, fontSize: 24, fontStyle: FontStyle.italic)),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.count,
    required this.icon,
    required this.iconColor,
    required this.isDarkMode,
    this.isPrimary = false,
  });

  final String label;
  final int count;
  final IconData icon;
  final Color iconColor;
  final bool isDarkMode;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isPrimary ? (isDarkMode ? const Color(0xFF3B82F6).withOpacity(0.05) : const Color(0xFF3B82F6).withOpacity(0.1)) : (isDarkMode ? const Color(0xFF1E1E1E) : const Color(0xFFF3F4F6)),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: isPrimary ? const Color(0xFF3B82F6) : (isDarkMode ? const Color(0xFF333333) : Colors.grey[200]!),
            width: isPrimary ? 2 : 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
                color: isDarkMode ? iconColor.withOpacity(0.3) : iconColor.withOpacity(0.2),
                shape: BoxShape.circle
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(height: 12),
          Text(label, style: TextStyle(color: Colors.grey[400], fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 4),
          Text(count.toString(), style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class _LessonCard extends StatelessWidget {
  const _LessonCard({
    required this.cardColor,
    required this.borderColor,
    required this.imageUrl,
    required this.level,
    required this.title,
    this.overlay,
  });

  final Color cardColor;
  final Color borderColor;
  final String imageUrl;
  final String level;
  final String title;
  final Widget? overlay;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 128,
            height: 80,
            child: Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    color: Colors.black38,
                    colorBlendMode: BlendMode.darken,
                  ),
                ),
                if (overlay != null)
                  Center(child: overlay!),
                Positioned(
                  top: 4,
                  left: 4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.teal[400]?.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(level, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: SizedBox(
              height: 80,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16), maxLines: 2)),
                      Icon(Icons.chevron_right_rounded, color: Colors.grey[400]),
                    ],
                  ),
                  const Row(
                    children: [
                      _TagButton(label: 'Chính tả', icon: Icons.schedule_rounded, isOrange: false),
                      SizedBox(width: 8),
                      _TagButton(label: 'Luyện nói', icon: Icons.schedule_rounded, isOrange: true),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TagButton extends StatelessWidget {
  const _TagButton({
    required this.label,
    required this.icon,
    required this.isOrange,
  });

  final String label;
  final IconData icon;
  final bool isOrange;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final Color color = isOrange ? Colors.orange : Colors.grey;
    final Color bgColor = isOrange ? (isDarkMode ? Colors.orange.withOpacity(0.1) : Colors.orange[50]!) : (isDarkMode ? Colors.grey[800]! : Colors.grey[100]!);
    final Color borderColor = isOrange ? (isDarkMode ? Colors.orange.withOpacity(0.3) : Colors.orange[200]!) : (isDarkMode ? Colors.grey[700]! : Colors.grey[200]!);
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
