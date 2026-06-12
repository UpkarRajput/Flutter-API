import 'package:flutter/material.dart';
import 'package:proj_03_nested_dataapi/Screen/Home_Screen.dart';
import 'package:proj_03_nested_dataapi/Screen/ScreenWithoutModel.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      // home: Homescreen(), // with Model
        home: Screenwithoutmodel(),
    );
  }
}