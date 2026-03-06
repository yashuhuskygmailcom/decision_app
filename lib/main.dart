import 'package:flutter/material.dart';
import 'dart:math';

void main()
{
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: decisionApp(),

  ));
}

class decisionApp extends StatefulWidget {
  const decisionApp({super.key});

  @override
  State<decisionApp> createState() => _decisionAppState();
}

class _decisionAppState extends State<decisionApp> {
  int ball_number = 1;

  void button_pressed()
  {
    ball_number = Random().nextInt(5) + 1;
  }
    
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      appBar: AppBar(
        centerTitle: true,
        title: Text('Decision App',style: TextStyle(fontSize: 25,color: Colors.white,fontWeight: FontWeight(400),),),
        backgroundColor: Colors.blue[800],
      ),
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image(image: AssetImage('images/ball$ball_number.png')),
              SizedBox(height: 20,),
              ElevatedButton(onPressed: () {
                setState(() {
                  button_pressed();
                });
              }, child: Text('Make a Decision',style: TextStyle(fontSize: 20,color: Colors.black),),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              ),
            ],
          ),
      )
    );
  }
}
