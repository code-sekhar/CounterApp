import 'package:flutter/material.dart';
import 'counterpage.dart';
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Home Page',
      home: CounterPage(),
    );
  }
}
