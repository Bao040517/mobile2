import 'package:flutter/material.dart';

class MediaItem extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String level;
  final String duration;
  final String listeners;
  final bool isYoutube;
  final bool isPro;
  final List<String> tags;

  const MediaItem({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.level,
    required this.duration,
    required this.listeners,
    required this.tags,
    this.isYoutube = false,
    this.isPro = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 288,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: isPro ? Colors.amber : Colors.grey.withOpacity(0.2), width: isPro ? 2.0 : 1.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10.0,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 176,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16.0),
                    topRight: Radius.circular(16.0),
                  ),
                  child: Image.network(
                    imageUrl,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                // Listeners Count
                Positioned(
                  top: 12,
                  left: 12,
                  child: Row(children: [
                     if (isPro)
                      Container(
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
                      ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.headset, color: Colors.white, size: 14.0),
                          const SizedBox(width: 4.0),
                          Text(
                            listeners,
                            style: const TextStyle(color: Colors.white, fontSize: 12.0, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ]),
                ),
                // Level
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
                    decoration: BoxDecoration(
                      color: level.contains('A') ? Colors.lightGreen[400] : Colors.white,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Text(
                      level,
                      style: TextStyle(
                        fontSize: 12.0,
                        fontWeight: FontWeight.bold,
                        color: level.contains('A') ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                ),
                // Youtube button
                if (isYoutube)
                  Positioned(
                    bottom: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.play_arrow, color: Colors.red, size: 16.0),
                          SizedBox(width: 4.0),
                          Text('Youtube', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                // Duration
                Positioned(
                  bottom: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.schedule, color: Colors.white, size: 12.0),
                        const SizedBox(width: 4.0),
                        Text(
                          duration,
                          style: const TextStyle(color: Colors.white, fontSize: 12.0, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: tags.map((tag) => 
                    Container(
                      margin: const EdgeInsets.only(right: 8.0),
                      child: Text(tag, style: TextStyle(fontSize: 14.0, color: Colors.grey[700])),
                    )
                  ).toList(),
                ),
                const SizedBox(height: 8.0),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.bold,
                    color: isPro ? Colors.amber[700] : Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
