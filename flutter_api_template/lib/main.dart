import 'package:flutter/material.dart';
import 'package:flutter_api_template/screens/ScreenWithoutModel.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter API Practice',
      // home: const HomeScreen(), // with model
      home: const Screenwithoutmodel(),   // without model using in api class  
    );
  }
}