import 'package:flutter/material.dart';
import 'package:railio/constants/app_colors.dart';
import 'homeScreen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        actionsPadding: EdgeInsets.only(right: 20),
        actions: [
          const Text(
            'Explore as guest',
            style: TextStyle(
              color: Color.fromARGB(255, 8, 138, 245),
              fontSize: 16,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 30),
            Image.asset('lib/assets/Icons/directions_subway.png'),
            const SizedBox(height: 30),
            const Text('Hello , traveller', style: TextStyle(fontSize: 30)),
            const SizedBox(height: 15),
            const Text(
              'Your next chapter is a train ride away\nLog in or create your Railio account.',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 30),
            TextField(
              maxLength: 10,
              decoration: InputDecoration(
                border: OutlineInputBorder(borderSide: BorderSide(width: 1)),
                label: Text('Mobile Number'),
                hintText: ' Enter Mobile Number',
                prefix: Text('+91 '),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: Text('We’ll send you a one-time verification code.'),
            ),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.buttons,
                  foregroundColor: AppColor.text,
                  minimumSize: Size(114, 56),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                  );
                },
                child: Text('Continue'),
              ),
            ),
            const SizedBox(height: 20),
            Center(child: const Text('or continue with')),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(minimumSize: Size(205, 56)),
                onPressed: () {},
                child: Text('Continue with Google'),
              ),
            ),
            const SizedBox(height: 40),
            Align(
              alignment: Alignment.bottomCenter,
              child: const Text(
                'By continuing, you agree to our Terms of Service\nand Privacy Policy.',
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
