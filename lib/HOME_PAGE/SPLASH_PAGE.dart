
import 'dart:async';

import 'package:color_matching/HOME_PAGE/HOME_PAGE.dart';
import 'package:flutter/material.dart';

class splash_page extends StatefulWidget {
  const splash_page({super.key});

  @override
  State<splash_page> createState() => _splash_pageState();
}

class _splash_pageState extends State<splash_page> {

  @override
  void initState() {
    Timer(Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>HomePage(),));
    });

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: Center(child: Image.asset('assets/paint.png',height: 300,)),
              ),
              Text('Color Match Game',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 28,color: Colors.white),),


              SizedBox(height: 20),

              CircularProgressIndicator(), // Loading indicator

              SizedBox(height: 10),

              Text(
                'Loading...',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),

            ],
          ),
    );
  }
}
