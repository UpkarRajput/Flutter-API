import 'package:flutter/material.dart';

import '../models/User.dart';
import '../services/api.dart';

class HomeScreenWithModel extends StatefulWidget {
  const HomeScreenWithModel({super.key});

  @override
  State<HomeScreenWithModel> createState() => _HomeScreenWithModelState();
}

class _HomeScreenWithModelState extends State<HomeScreenWithModel> {

User? user;

bool isLoading = false;

_getUser(){
  isLoading = true;
  ApiServices().getUser().then((value){
    setState(() {
      user = value;
      isLoading = false;
    },);
  }).catchError((error){
    setState(() {
      isLoading = false;
    });
  });
}

  @override
  initState() {
    super.initState();
    _getUser();
  }


  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Flutter API with Model'),
      ),
      body: isLoading == true ?
      const Center(child: CircularProgressIndicator()) :
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(user!.title.toString(),style: const TextStyle(fontSize: 20,fontWeight: FontWeight.bold, color: Colors.black),),
          Text(user?.body ?? 'No Body',style: const TextStyle(fontSize: 16),),
          Text(user!.id.toString(),style: const TextStyle(fontSize: 25,color: Colors.yellow),),
        ],
      ),
    );
  }
}