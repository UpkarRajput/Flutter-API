import 'package:flutter/material.dart';
import 'package:proj_02_list_dataapi/Screen/HomeScreen.dart';
import 'package:proj_02_list_dataapi/Screen/ScreenWithoutModel.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: const Homescreen(), // with model
      home: const Screenwithoutmodel(), // without model
    );
  }
}
