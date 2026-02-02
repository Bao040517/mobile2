import 'package:flutter/material.dart';
enum CardStyle {
  textOverlay,
  iconOverlay,
  splitColor,
  gradient }

class VocabularySetCard extends StatelessWidget {
  final String title;
  final int wordCount;
  final CardStyle style;
  final String? imageUrl;
  final Color? backgroundColor;
  final Map<String, dynamic> styleParams;

  const VocabularySetCard({
    super.key,
    required this.title,
    required this.wordCount,
    required this.style,
    this.imageUrl,
    this.backgroundColor,
    this.styleParams = const {},
  });

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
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
            AspectRatio(
              aspectRatio: 4 / 3,
              child: _buildCardTop(),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12.0, 8.0, 12.0, 2.0), // Reduced spacing
              child: Text(
                title,
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: isDarkMode ? Colors.white : Colors.black),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12.0, 0, 12.0, 8.0), // Reduced spacing
              child: Row(
                children: [
                  Icon(Icons.layers_outlined, size: 14, color: Colors.grey[500]),
                  const SizedBox(width: 4),
                  Text(
                    wordCount.toString(),
                    style: TextStyle(fontSize: 12, color: Colors.grey[500], fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardTop() {
    final BoxDecoration decoration = style == CardStyle.gradient
        ? BoxDecoration(
            gradient: LinearGradient(
              colors: styleParams['gradientColors'] ?? [Colors.grey, Colors.grey],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          )
        : BoxDecoration(
            color: backgroundColor ?? Colors.grey[200],
          );

    return Container(
        decoration: decoration,
        child: Stack(
            fit: StackFit.expand,
            children: [
                 if (imageUrl != null)
                    Image.network(
                        imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => const Center(child: Icon(Icons.error)),
                    ),
                _buildStyleLayer()
            ],
        ),
    );
  }

  Widget _buildStyleLayer() {
    switch (style) {
      case CardStyle.textOverlay:
        return Center(
          child: Text(
            styleParams['text'] ?? '',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: styleParams['color'] ?? Colors.white, height: 1.1, shadows: const [Shadow(blurRadius: 4, color: Colors.black26)] ),
          ),
        );
      case CardStyle.splitColor:
        return Row(
          children: [
            Container(
              width: 60,
              color: styleParams['color'] ?? Colors.blue,
              child: Center(child: Icon(styleParams['icon'], color: Colors.white, size: 24)),
            ),
            Expanded(
              child: Container(
                color: Colors.white,
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(styleParams['subtitle'] ?? '', style: TextStyle(fontSize: 8, color: styleParams['color'], fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(styleParams['title'] ?? '', textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Colors.black, height: 1.1)),
                    const SizedBox(height: 4),
                    Text(styleParams['description'] ?? '', style: const TextStyle(fontSize: 7, color: Colors.grey)),
                  ],
                ),
              ),
            )
          ],
        );
      case CardStyle.gradient:
         return Center(
          child: Transform.rotate(
            angle: -0.15,
            child: Container(
              width: 120,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(styleParams['title'] ?? '', textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Colors.black)),
                  Container(height: 2, width: 25, color: styleParams['lineColor'] ?? Colors.amber, margin: const EdgeInsets.symmetric(vertical: 4)),
                  Text(styleParams['subtitle'] ?? '', style: const TextStyle(fontSize: 6, fontWeight: FontWeight.bold, color: Colors.grey)),
                ],
              ),
            ),
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }
}
