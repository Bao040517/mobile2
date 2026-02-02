import 'package:flutter/material.dart';

class ContentCard extends StatelessWidget {
  final String imageUrl;
  final String? title;
  final String? level;
  final String? duration;
  final String? listeners;
  final bool isYoutube;
  final bool isPro;
  final List<String> tags;
  final VoidCallback? onTap; // Added onTap callback

  const ContentCard({
    super.key,
    required this.imageUrl,
    this.title,
    this.level,
    this.duration,
    this.listeners,
    this.isYoutube = false,
    this.isPro = false,
    this.tags = const [],
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasTextContent = title != null && title!.isNotEmpty;
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: onTap, // Use the onTap callback
      borderRadius: BorderRadius.circular(16.0),
      child: Container(
        width: hasTextContent ? 288 : 220,
        decoration: BoxDecoration(
          color: isDarkMode ? Colors.grey[850] : Colors.white,
          borderRadius: BorderRadius.circular(16.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 150,
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: hasTextContent 
                          ? const BorderRadius.only(
                              topLeft: Radius.circular(16.0),
                              topRight: Radius.circular(16.0),
                            )
                          : BorderRadius.circular(16.0),
                      child: Image.network(
                        imageUrl,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Icon(Icons.error, color: Colors.red),
                          );
                        },
                      ),
                    ),
                    if (listeners != null || isPro)
                      Positioned(
                        top: 12,
                        left: 12,
                        child: Row(children: [
                          if (isPro) _buildProBadge(),
                          if (listeners != null) _buildInfoChip(icon: Icons.headset, text: listeners!),
                        ]),
                      ),

                    if (level != null)
                      Positioned(
                        top: 12,
                        right: 12,
                        child: _buildLevelChip(level!),
                      ),

                    if (isYoutube)
                      Positioned(
                        bottom: 12,
                        left: 12,
                        child: _buildInfoChip(icon: Icons.play_arrow, text: 'Youtube', iconColor: Colors.red, isWhite: true),
                      ),

                    if (duration != null)
                      Positioned(
                        bottom: 12,
                        right: 12,
                        child: _buildInfoChip(icon: Icons.schedule, text: duration!),
                      ),
                  ],
                ),
              ),
              if (hasTextContent)
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (tags.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Row(
                            children: tags.map((tag) => 
                              Container(
                                margin: const EdgeInsets.only(right: 8.0),
                                child: Text(tag, style: TextStyle(fontSize: 14.0, color: Colors.grey[700]))
                              )
                            ).toList(),
                          ),
                        ),
                      Text(
                        title!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.bold,
                          color: isPro ? Colors.amber[700] : (isDarkMode ? Colors.white : Colors.black),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip({required IconData icon, required String text, Color? iconColor, bool isWhite = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 5.0),
      decoration: BoxDecoration(
        color: isWhite ? Colors.white : Colors.black.withOpacity(0.6),
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Row(
        children: [
          Icon(icon, color: isWhite ? iconColor : Colors.white, size: 14.0),
          const SizedBox(width: 4.0),
          Text(
            text,
            style: TextStyle(color: isWhite ? Colors.black : Colors.white, fontSize: 12.0, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
  
  Widget _buildLevelChip(String level) {
     final bool isBeginner = level.toUpperCase().contains('A');
     return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
      decoration: BoxDecoration(
        color: isBeginner ? Colors.lightGreen[400] : Colors.white,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Text(
        level,
        style: TextStyle(
          fontSize: 12.0,
          fontWeight: FontWeight.bold,
          color: isBeginner ? Colors.white : Colors.black,
        ),
      ),
    );
  }

  Widget _buildProBadge() {
    return Container(
      margin: const EdgeInsets.only(right: 6.0),
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      decoration: BoxDecoration(
        color: Colors.amber,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: const Row(
        children: [
          Icon(Icons.workspace_premium, color: Colors.white, size: 14.0),
          SizedBox(width: 4.0),
          Text('PRO', style: TextStyle(color: Colors.white, fontSize: 12.0, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
