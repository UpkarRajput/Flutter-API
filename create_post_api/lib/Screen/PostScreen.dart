import 'package:flutter/material.dart';

class Postscreen extends StatefulWidget {
  final String? title;
  final String? body;
  final int? userId;
  const Postscreen({super.key, this.title, this.body, this.userId});

  @override
  State<Postscreen> createState() => _PostscreenState();
}

class _PostscreenState extends State<Postscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: Text("Post data"),
      ),
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("title : ${widget.title}",textScaleFactor: 2,),
            Text("body : ${widget.body}",textScaleFactor: 2,),
            Text("userId : ${widget.userId}",textScaleFactor: 2,)
          ],
        ),
      ),
    );
  }
}