
import 'package:flutter/material.dart';
import 'package:mobile2/screens/content_detail_screen.dart';
import 'package:mobile2/screens/login_screen.dart';
import 'package:mobile2/widgets/content_card.dart';
import 'package:mobile2/widgets/section_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.network(
            'https://lh3.googleusercontent.com/aida-public/AB6AXuBnCjrvhxTMb2Mcf5tw5xm5lahO0GZdqvffG1iVB-Y7y4fCB9y21kA405HjX53oVnvMrBOI3GU5-0U0FM-gkvjvVvrUDt01OhcU12i2DiLm1JOJmOpw4pCZmmeGiymHkgjeC5LZ19nYWGGR2eajw6mNjH-2GrqVpnWfduotvZ6SKWZnAvm8H6IR9a1KwfI6PbwSJRZGYhEqjVnxpmLe1zCD4xpDNmXOhp2b2JRrfZ2HP0TucK0HhM-i3Uccn-XWuizcPNlmh16zTg',
          ),
        ),
        title: const Text('Parroto', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
            child: const Text('Login', style: TextStyle(color: Colors.black)),
          ),
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.black54),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.amber.withOpacity(0.4)),
                  borderRadius: BorderRadius.circular(24.0),
                  color: Colors.white,
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Dành cho người đã có kinh nghiệm',
                          style: TextStyle(
                            fontSize: 18.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Icon(Icons.expand_more, color: Colors.grey),
                      ],
                    ),
                    SizedBox(height: 4.0),
                    Text(
                      'Nâng cao kỹ năng với tốc độ nói thực tế và các chủ đề phức tạp hơn',
                      style: TextStyle(fontSize: 14.0, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  ActionChip(
                    label: const Text('# Movie short clip'),
                    onPressed: () {},
                  ),
                  const SizedBox(width: 8.0),
                  ActionChip(
                    label: const Text('# Daily English Conversation'),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24.0),
            SectionHeader(
              title: 'Movie short clip',
              allText: 'Xem tất cả (140)',
              onViewAll: () {},
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 16.0),
              child: Row(
                children: [
                  ContentCard(
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDiwnMnzUIr3LWoMb17a2tvwXlT0RtAvkUKSCG4BG9skbS9yaprQG3uT4HWNQeoBvLfl88MfQEfUQHMmjVmvsGuejM8WLQ4jA3leYdXSheULJN1f7epylug3IU-t2RYIm_NNKFlw9de8sxrqxcSQpWnxXlZD27DtqVemgantx1WWtS9uSlMmJJzQTCy6kv3tBsbtMoBDtaGiPyucPMAnpObJTTJwmPU6qHGG5fDWzP9YfBTgHofT1b4sGrP29pBcQFs0IV6El0-SA',
                    title: 'Toy Story Tribute',
                    level: 'B2',
                    duration: '01:53',
                    listeners: '13,758',
                    isYoutube: true,
                    tags: const ['Dictation', 'Shadowing'],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ContentDetailScreen(title: 'Toy Story Tribute')),
                      );
                    },
                  ),
                  const SizedBox(width: 16.0),
                  ContentCard(
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuD_dbx-o_pepfuNON3Qd-_9KL0p2s8fwgEpq6tqFvTayAnjtJAwNjjTCMga-Uqh8C5DHrW5i6Oilr9ASlqFmX2hMxARJu2dGuJFcL-YQx0Id1ez_8wXF0rsrKNGf4yw9HRTQZdUUUUetWDkD5VrTdviA8NueJD17m4JxrnokkQP92XWoFc_HvRE8QwYbKsB9kTcFoYWCQvp1HVI2cOcBk7gqtpDASkUNb17RHDCqmmZQCb41Tztxx1t5YIHGOmTJ4qJ6szSqKn01Q',
                    title: 'TOM & JERRY | Classic Adventures...',
                    level: 'B1',
                    duration: '00:50',
                    listeners: '15,345',
                    isYoutube: true,
                    isPro: true,
                    tags: const ['Dictation'],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ContentDetailScreen(title: 'TOM & JERRY | Classic Adventures...')),
                      );
                    },
                  ),
                   const SizedBox(width: 16.0),
                  ContentCard(
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCn9SRA4GyT1u-WOMehB_j5CzufjgV5jN5dDHkM5B9aaeJ7mR7ky_hUjf2yfriUpfOWDfNb4Mglt_HeoX9Ai6UfVk8NcWzKoDo0RdkaTw29fBiZy7bOWFSswlxM5YSRoDP3YG1aC8yNQzn_wXtRv1NGs9h4WYAN6s7TIq5fEM2khtlKgCA3qJteu37lU9nlhRKA8YSDwdTqO38QWekytOJ07GVXgkn2_UrCPojJNOLDbjYBxa6oBQxrn8U0x0NXuzJLMcjgJIExig',
                    title: 'RVICE | Official Trailer - Marvel Entertainment',
                    level: 'B1',
                    duration: '00:50',
                    listeners: '10,123',
                     tags: const ['Shadowing'],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ContentDetailScreen(title: 'RVICE | Official Trailer - Marvel Entertainment')),
                      );
                    },
                  ),
                ],
              ),
            ),
            SectionHeader(
              title: 'Bài học hàng ngày',
              allText: 'Xem tất cả (49)',
              onViewAll: () {},
            ),
             SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 16.0),
              child: Row(
                children: [
                  ContentCard(
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDy-7-Xd6ynRgw8NJWHqKU14VCo-0HcYSZgcsUDKoaTr6K2Hb9-MPx9FsARLolCSUn5S9jBE-BHBLWQOAL0R0aye3R6tZ8lLvJ18qg48T0wkabVzpEtsOe7C-16z3vvX6Sw0DBjIp2g-CYtbfT1v8KZ1EmvklpIrXSkORucIVzM8ViwDVsotVAS88L3jyZzrUQ-4KhNDkJTT-Hj5qUbtgDqFr4pRVS-EKh93e_6ojyfXWW45rraMqZCRCt5PMWxKj6TPYDCrRKd-g',
                    title: 'Day By Day - one minute phrase lesson (series #46) | Learn Engli...',
                    level: 'A2',
                    duration: '01:52',
                    listeners: '17,233',
                    isYoutube: true,
                    tags: const ['Dictation', 'Shadowing'],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ContentDetailScreen(title: 'Day By Day - one minute phrase lesson (series #46) | Learn Engli...')),
                      );
                    },
                  ),
                  const SizedBox(width: 16.0),
                   ContentCard(
                    imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDnNJuI1HpJve2uCy-sHJDtMux6xQHVBymGXRCzbgseZIgU_ZtcjqNjy_E021RvZ3Si2LSR5f7dfKK6HBtk1q9xRkLvQeeMl9jI99Vc7dfRSRONvQgAwFei9v9afQ_TSy9TPVh1DW9sltuv2neyph84Mmvw8RuY2uuk9lcXCJxkynrPdj5HrOAIQ7xwScTV3gtxmSg7ZCSWnGTqmnmCv3qHgZxaXq5dKTZ-75ycGK23sjILkYSHXwWLatO5TOcKUPUyfSAkyJCoDg',
                    title: '9 Ways to Ask 1',
                    level: 'B1',
                    duration: '01:52',
                    listeners: '15,345',
                    isYoutube: true,
                    isPro: true,
                    tags: const ['Dictation'],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ContentDetailScreen(title: '9 Ways to Ask 1')),
                      );
                    },
                  ),
                ],
              ),
            ),
             const SizedBox(height: 8.0),
            SectionHeader(
              title: 'IELTS Listening',
              allText: 'Xem tất cả (79)',
              onViewAll: () {},
            ),
             SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 16.0),
                child: Row(
                  children: [
                    ContentCard(
                        imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCJFryvy3n3VR5_vsoTgWDkI3-Gwq76IF0k9XVfWr6SqC9tQu8Uf8jL-VC4j13RJB8F84uHNxAMzpbMqiD3Yndd3aqr9BvD_7X4tPSNiz8w4aADAGXQAkOhOWtOWnrGq82lkLgxfEb7P9iEblM5Z5sa5q9MiZBYDR0PWWqaBag8txZV90iQGtdJ2xcyvZUg5UUDnCRVIp3W3czo_xUqLx8CUK_HJp2HVkCB0gakTKwmQkWpvpx5sCF_r5k46vk6zr42nAbFCcjMfQ',
                        title: 'IELTS Listening Practice Test 1',
                        level: 'C1',
                        duration: '25:30',
                        listeners: '8,991',
                        tags: const ['Practice Test', 'Section 1-4'],
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const ContentDetailScreen(title: 'IELTS Listening Practice Test 1')),
                          );
                        },
                    ),
                    const SizedBox(width: 16.0),
                    ContentCard(
                        imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCJDLpzBcFbNsSWtXCgBzrCqu22GOaG9skuBtkR1PWKHffBvv8f1XbNEqD786R150vM1i8FZzrpsNnC33Rk-zNRBX_OFAPAx6nhr_bedgo3aws0JF0dSVzOnqetA-EkZHTX81et0XH0HuHKIsze3dCqf-vjmr2K7AeJ6LaihF7XE5sQf-o1z1SW_9IWWUi2qahg5LQSJxzrTTsEqwZlr6PwIrnSruUAUB8dPGB7C5cUGV36gIVleNpAHQJ6cFvhuQ9w7MmDA-KgDw',
                        title: 'Tips for IELTS Listening Section 3',
                        level: 'B2',
                        duration: '12:15',
                        listeners: '11,420',
                        isYoutube: true,
                        tags: const ['Tips', 'Multiple Choice'],
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const ContentDetailScreen(title: 'Tips for IELTS Listening Section 3')),
                          );
                        },
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
