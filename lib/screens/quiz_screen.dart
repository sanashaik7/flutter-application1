import 'package:flutter/material.dart';
import '../data/questions.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int index = 0;
  int score = 0;
  int? selectedAnswer;

  void checkAnswer(int selectedIndex) {
    setState(() {
      selectedAnswer = selectedIndex;
    });

    Future.delayed(Duration(seconds: 1), () {
      if (selectedIndex == questions[index].correctIndex) {
        score++;
      }

      if (index < questions.length - 1) {
        setState(() {
          index++;
          selectedAnswer = null;
        });
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => ResultScreen(score: score),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var q = questions[index];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Question ${index + 1}/${questions.length}",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFF6A1B9A), // 🔥 navbar color
        elevation: 6,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 20),

            // Question
            Text(
              q.question,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 30),

            // Options
            ...List.generate(q.options.length, (i) {
              Color getColor() {
                if (selectedAnswer == null) {
                  return Colors.deepPurple;
                }

                if (i == questions[index].correctIndex) {
                  return Colors.green;
                } else if (i == selectedAnswer) {
                  return Colors.red;
                }
                return Colors.grey;
              }

              return Container(
                width: double.infinity,
                height: 60,
                margin: EdgeInsets.symmetric(vertical: 8),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: getColor(),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: selectedAnswer == null
                      ? () => checkAnswer(i)
                      : null,
                  child: Text(
                    q.options[i],
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}