import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(
    MaterialApp(
      home: SafeArea(
        child: MagicApp(),
      ),
    ),
  );
}

class MagicApp extends StatefulWidget {
  const MagicApp({super.key});

  @override
  State<MagicApp> createState() => _MagicAppState();
}

class _MagicAppState extends State<MagicApp> {

  int randomNumber = 1;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.blue,
        appBar: AppBar(
          backgroundColor: Colors.blue[900],
          title: Center(
            child: Text(
              'Ask Me Anything',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 40.0
              ),
            ),
          ),
        ),
        body: Expanded(
          child: Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                )
              ),
              onPressed: () {
                setState(() {
                  randomNumber = Random().nextInt(5)+1;
                });
              },
              child: Image.asset('images/ball$randomNumber.png'),
            ),
          ),
        ),
      ),
    );
  }
}


