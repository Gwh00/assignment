import 'package:flutter/material.dart';
import 'dart:typed_data';

class ResultScreen extends StatelessWidget {
  final Uint8List image;
  final String suggestion;

  const ResultScreen({super.key, required this.image, required this.suggestion});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your AI Travel Plan'), backgroundColor: Colors.blueAccent),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("AI Generated Poster", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.memory(image), // Task 2 Display [cite: 25]
            ),
            const SizedBox(height: 20),
            const Text("AI Travel Recommendations", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(color: const Color.fromARGB(255, 202, 67, 67), borderRadius: BorderRadius.circular(10)),
              child: Text(suggestion, style: const TextStyle(fontSize: 16)), // Task 3 Display [cite: 31]
            ),
          ],
        ),
      ),
    );
  }
}