import 'package:flutter/material.dart';
import 'final_page.dart';

class QuestionPage3 extends StatelessWidget {
  void checkAnswer(BuildContext context, bool isCorrect) {
    if (isCorrect) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => FinalPage()),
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
                "When are we celebrating valentines? 💕",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color.fromRGBO(176, 160, 233, 1),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 50),
              buildOptionButton(context, "Tomorrow", false),
              SizedBox(height: 20),
              buildOptionButton(context, "The Day after tomorrow", false),
              SizedBox(height: 20),
              buildOptionButton(context, "9 March 2026", true),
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
