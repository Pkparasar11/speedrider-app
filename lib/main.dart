import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(SpeedRiderApp());
}

class SpeedRiderApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SpeedRider',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      home: HomeScreen(),
    );
  }
}
