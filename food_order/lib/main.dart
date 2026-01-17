import 'package:flutter/material.dart';
import 'screens/get_started.dart'; // Adjust path if needed

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GetStarted(), // This will show your GetStarted page
    );
  }
}
