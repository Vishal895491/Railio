import 'package:flutter/material.dart';
import 'package:railio/screens/exploreScreen.dart';
import 'package:railio/screens/welcomeScreen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 13, top: 8),
            child: Image.asset(
              'lib/assets/Icons/Clip path group.png',
              width: 60,
              height: 60,
            ),
          ),
        ],
        title: Padding(
          padding: EdgeInsets.only(top: 18, left: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'GOOD MORNING, AARAV',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text('Where to next?', style: TextStyle(fontSize: 28)),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                label: Text('From'),
                hintText: 'Agra',
              ),
            ),
            SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(label: Text('To'), hintText: 'Delhi'),
            ),
            Align(
              alignment: Alignment.topLeft,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
                onPressed: () {
                  showDatePicker(
                    context: context,
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2030, 30, 12),
                  );
                },
                child: Icon(Icons.calendar_month),
              ),
            ),
            Spacer(),
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ExploreScreen()),
                    );
                  },
                  icon: Image.asset('lib/assets/Icons/TrainIcon.png'),
                ),
                Spacer(),
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                    );
                  },
                  icon: Image.asset('lib/assets/Icons/Icon_Location.png'),
                ),

                Spacer(),
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => WelcomeScreen()),
                    );
                  },
                  icon: Image.asset('lib/assets/Icons/Icon_profile.png'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
