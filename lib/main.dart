import 'package:flutter/material.dart';
import 'home_page.dart';    
import 'history_page.dart';  

void main() {
  runApp(MyWorkoutApp());
}

class MyWorkoutApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyWorkout Tracker',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
    );
  }
}
