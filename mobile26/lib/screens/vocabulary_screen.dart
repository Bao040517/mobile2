import 'package:flutter/material.dart';
import 'package:mobile2/widgets/vocabulary_section.dart';
import 'package:mobile2/widgets/vocabulary_set_card.dart';

class VocabularyScreen extends StatelessWidget {
  const VocabularyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? Colors.black : const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: isDarkMode ? Colors.black.withOpacity(0.8) : const Color(0xFFF9FAFB).withOpacity(0.8),
        title: const Text('Từ vựng', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
        automaticallyImplyLeading: false, // Hide back button on this main screen
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            VocabularySection(
              title: 'Common English Vocabulary',
              count: 2,
              cards: [
                VocabularySetCard(
                  title: '1000 common English words',
                  wordCount: 992,
                  style: CardStyle.textOverlay,
                  imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuC80Y2F-_cD8I4UA8vDnDazJwZ4rtXGoCwa8m0sb73Vq8o_PHTk5gE_uImqWc_NtvsqI1tL9rBO2LfTZXMA2c937Y5mk-ogXtBN1qIuaQT3AKSbTDXs10n1R8R1n103nSDeeyLlqeiKyQ9Yqb12Orez1ixhuvtgZxUN6NwRA-Yw0EUhmkNyaHB86QdjK-JiZDv_SrgQT2LQaU09Z4K-YiVrBB7vgreqxghXzwNN7jaI9Nw4stqDOw3fi1khZfKGFOu2pwQEBKTAbg',
                  backgroundColor: Colors.green[100],
                  styleParams: const {
                    'text': '1000\nENGLISH',
                    'color': Color(0xFF065F46),
                  },
                ),
                VocabularySetCard(
                  title: 'Conversational English Vocabulary',
                  wordCount: 326,
                  style: CardStyle.textOverlay,
                  imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDcr6BkXE3VbDT7JGQmC7LRWcVIImB_oPFIc6Ga4mtpELNejZNWg06JBbh7PH48IBwv_SY-hGY3oHFKbOA6nIsuVxHQtERikGnaTUvhDurSammaxP4k9qFRSEO35aSoxK8gYYRc88Iqn2q5iveEJYISSQIySxRivtSadnTesNqBH3goUFcFinFc9eqYsLmsYoRY0XJM-dfF9au864D6NXaH78EjPJizM6JVC-SH8JkJHfq4DO2-ZPj8rw4WxHaEdBDaQ6xfae3uxw',
                  backgroundColor: Colors.amber[100],
                  styleParams: const {
                     'text': 'Conversational\nEnglish Vocabulary',
                     'color': Color(0xFF92400E),
                  },
                ),
              ],
            ),
             const SizedBox(height: 24),
             VocabularySection(
              title: 'Oxford Vocabulary',
              count: 2,
              cards: [
                VocabularySetCard(
                  title: '3000 Oxford Vocabulary A1',
                  wordCount: 759,
                  style: CardStyle.splitColor,
                  backgroundColor: Colors.lightBlue[100], // Corrected color
                  styleParams: const {
                    'color': Color(0xFF0284C7),
                    'icon': Icons.menu_book_outlined,
                    'subtitle': 'FLASHCARD DECK',
                    'title': '3000 Oxford Vocabulary A1',
                    'description': 'Build Your Foundation',
                  },
                ),
                VocabularySetCard(
                  title: '3000 Oxford Vocabulary A2',
                  wordCount: 827,
                  style: CardStyle.splitColor,
                  backgroundColor: Colors.indigo[100],
                  styleParams: const {
                    'color': Color(0xFF4F46E5),
                    'icon': Icons.school_outlined,
                    'subtitle': 'FLASHCARD DECK',
                    'title': '3000 Oxford Vocabulary A2',
                    'description': 'Build Your Foundation',
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),
            VocabularySection(
              title: 'TOEIC Vocabulary',
              count: 1,
              cards: [
                VocabularySetCard(
                  title: '600 essential words for the TOEIC',
                  wordCount: 622,
                  style: CardStyle.gradient,
                  styleParams: {
                    'gradientColors': [const Color(0xFF3B82F6), const Color(0xFFF59E0B)],
                    'title': '600 ESSENTIAL WORDS',
                    'lineColor': const Color(0xFFF59E0B),
                    'subtitle': 'For the TOEIC',
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
