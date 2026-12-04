import 'package:flutter/material.dart';
import 'travelLightScreen.dart';

class PlanSmarterScreen extends StatelessWidget {
  const PlanSmarterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading:
            false, // Used to remove back arrow from app bar
        title: Row(
          children: [
            Image.asset(
              'lib/assets/Icons/directions_subway.png',
              width: 28,
              height: 28,
            ),
            const SizedBox(width: 10),
            const Text('Railio', style: TextStyle(fontSize: 16)),
          ],
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(padding: EdgeInsets.only(right: 4)),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TravelLightScreen()),
              );
            },
            child: Text('Skip', style: TextStyle(fontSize: 20)),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 20),
          Center(
            child: Image.asset(
              'lib/assets/images/Illustration.png',
              width: 364,
              height: 300,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'PLAN SMARTER',
            style: TextStyle(
              fontSize: 10,
              color: Color.fromARGB(255, 5, 133, 237),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Less waiting.\nMore certainty.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22),
          ),
          const SizedBox(height: 15),
          const Text(
            'See seat availability and fares at a glance.\nMake your next move with confidence.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 100),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color.fromARGB(255, 46, 66, 242),
              foregroundColor: Colors.white,
              minimumSize: Size(114, 56),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TravelLightScreen()),
              );
            },
            child: const Text('Continue'),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}
