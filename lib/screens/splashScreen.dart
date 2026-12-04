
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget{
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor:Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children:[
           Center(
            child:SizedBox(
              child:Image.asset('lib/assets/Icons/Brand.png'),
            ),
          ),
          const SizedBox(height:100),
          Center(
             child:SizedBox(
              width : 350,
              height: 300,
              child : Image.asset("lib/assets/images/train_image.png"),
            ),
          ),
          Text('A better way to railway.'),
          const SizedBox(height:200),
          const SizedBox(
            child:Text('YOUR NEXT JOURNEY STARTS HERE',
              style: TextStyle(
                fontSize: 10,
                fontWeight:FontWeight.bold,
              ),
            ),
          ),
        ]
      ),
    );
  }
}