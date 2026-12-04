import 'package:flutter/material.dart';
import 'welcomeScreen.dart';

class TravelLightScreen extends StatelessWidget {
  const TravelLightScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        title: Row(
          children: [
            Image.asset(
              'lib/assets/Icons/directions_subway.png',
              width: 28,
              height: 28,
            ),
            const SizedBox(width: 10),
            const Text('Railio', style: TextStyle(fontSize: 16)),
            const SizedBox(width: 250),
            const Text(
              'Skip',
              style: TextStyle(
                fontSize: 16,
                color: Color.fromARGB(255, 7, 137, 243),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Image.asset('lib/assets/images/BagImage.png')),
          const Text(
            'TRAVEL LIGHT',
            style: TextStyle(fontSize: 12, color: Colors.blue),
          ),
          const SizedBox(height: 10),
          const Text(
            'Your journeys.\nAll in one place.',
            style: TextStyle(fontSize: 22),
          ),
          const SizedBox(height: 20),
          const Text(
            'Keep tickets, PNR updates and live train\ninformation together. Just enjoy the ride.',
            style: TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 100),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: Size(130, 56),
              backgroundColor: const Color.fromARGB(255, 24, 71, 227),
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => WelcomeScreen()),
              );
            },
            child: Text('Get started'),
          ),
        ],
      ),
    );
  }
}
