import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  final String? token;
  final String? name;
  const Homescreen({super.key, this.token, this.name});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen"),),
      body:
      Column(
        children: [
           Text('Token: ${widget.token}',textScaleFactor: 2,),
            Text('firstName: ${widget.name}',textScaleFactor: 2,),

        ],
      )      
    );
  }
}