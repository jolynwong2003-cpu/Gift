import 'package:flutter/material.dart';
import 'question_page3.dart';

class QuestionPage2 extends StatelessWidget {
  void checkAnswer(BuildContext context, bool isCorrect) {
    if (isCorrect) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => QuestionPage3()),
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
                "Which date did I express i am interested in you? 💕",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color.fromRGBO(176, 160, 233, 1),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 50),
              buildOptionButton(context, "1 Jan 2025", false),
              SizedBox(height: 20),
              buildOptionButton(context, "22 Dec 2024", false),
              SizedBox(height: 20),
              buildOptionButton(context, "31 Dec 2024", true),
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
