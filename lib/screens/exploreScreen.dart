import 'package:flutter/material.dart';
import 'planSmarterScreen.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 5,
        backgroundColor: Colors.white,

        title: Row(
          children: [
            const SizedBox(width: 10),
            SizedBox(
              child: Image.asset(
                'lib/assets/Icons/directions_subway.png',
                width: 28,
                height: 28,
              ),
            ),
            const SizedBox(width: 10),
            Text('Railio', style: TextStyle(fontSize: 14)),
          ],
        ),

        actions: [
          TextButton(
            style: TextButton.styleFrom(foregroundColor: Colors.blue),
            onPressed: () {
              // print('skip buton');
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PlanSmarterScreen()),
              );
            },
            child: Text('Skip'),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Image.asset(
              'lib/assets/images/train_image.png',
              width: 350,
              height: 300,
              fit: BoxFit.contain,
            ),
            SizedBox(height: 50),
            const Text(
              'EXPLORE INDIA, EFFORTLESSLY',
              style: TextStyle(
                fontSize: 10,
                color: Color.fromARGB(255, 3, 119, 214),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Every great journey\nstarts with a train.',
              style: TextStyle(fontSize: 26),
            ),
            const SizedBox(height: 10),
            const Text(
              'Find the right train, the right route and\nyour next little adventure.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 10),
            ),
            const SizedBox(height: 60),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 46, 66, 242),
                foregroundColor: Colors.white,
                minimumSize: Size(114, 56),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PlanSmarterScreen()),
                );
              },
              child: Text('Continue'),
            ),
          ],
        ),
      ),
    );
  }
}
