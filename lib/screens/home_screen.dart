import 'package:flutter/material.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Quiz App")),
      body: Center(
        child: ElevatedButton(
          child: Text("Start Quiz"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => QuizScreen()),
            );
          },
        ),
      ),
    );
  }
}