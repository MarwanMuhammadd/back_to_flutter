import 'package:back_to_flutter/pages/home_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const Review());
}

class Review extends StatelessWidget {
  const Review({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}
