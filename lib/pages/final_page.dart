import 'package:flutter/material.dart';

class FinalPage extends StatefulWidget {
  @override
  _FinalPageState createState() => _FinalPageState();
}

class _FinalPageState extends State<FinalPage>
    with SingleTickerProviderStateMixin {
  bool opened = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Envelope + Bunny Stack
            Stack(
              alignment: Alignment.center,
              children: [
                // Bunny
                AnimatedPositioned(
                  duration: Duration(seconds: 1),
                  bottom: opened ? 150 : 0,
                  child: Image.asset(
                    'assets/images/bunny.png',
                    width: 120,
                  ),
                ),

                // Envelope
                GestureDetector(
                  onTap: () {
                    setState(() {
                      opened = true;
                    });
                  },
                  child: Image.asset(
                    'assets/images/envelope.png',
                    width: 250,
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),

            // Invitation Text
            if (opened)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  "Yes we going celebrate it on the 9 March cus of my poor planning and poor time management. I was only able to book a ring making session on that day hahahaha... But thank you for loving me till now and hope we will be together for the rest of our lifes. I love you alot and hope this attain your forgiveness in not celebrating valentines today. BUT HAPPY VALENTINES DAY MY LOVE, I LOVE YOU",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
