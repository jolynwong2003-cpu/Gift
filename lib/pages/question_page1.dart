import 'package:flutter/material.dart';
import 'question_page2.dart';

class QuestionPage1 extends StatelessWidget {
  void checkAnswer(BuildContext context, bool isCorrect) {
    if (isCorrect) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => QuestionPage2()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Wrong answer 😈 Try again!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "What is my spirit animal? 💕",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color.fromRGBO(176, 160, 233, 1),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 50),
              buildOptionButton(context, "Goat", false),
              SizedBox(height: 20),
              buildOptionButton(context, "BlueBalls", true),
              SizedBox(height: 20),
              buildOptionButton(context, "Monkey", false),
            ],
          ),
        ),
      ),
    );
  }

  // ======== This function was missing ========
  Widget buildOptionButton(BuildContext context, String text, bool isCorrect) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        backgroundColor: const Color.fromARGB(255, 217, 142, 188),
      ),
      onPressed: () {
        checkAnswer(context, isCorrect);
      },
      child: Text(
        text,
        style: TextStyle(fontSize: 18),
      ),
    );
  }
}
