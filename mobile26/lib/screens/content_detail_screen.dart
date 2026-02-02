import 'package:flutter/material.dart';

class ContentDetailScreen extends StatelessWidget {
  final String title;

  const ContentDetailScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Center(
        child: Text('Chi tiết cho: $title'),
      ),
    );
  }
}
