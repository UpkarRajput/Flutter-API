import 'package:flutter/material.dart';
import 'screens/Screen_WithoutModel.dart';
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
      // home: const HomeScreenWithModel(),
       home: const ScreenWithoutmodel()
    );
  }
}