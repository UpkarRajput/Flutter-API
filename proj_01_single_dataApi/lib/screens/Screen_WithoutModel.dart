import 'package:flutter/material.dart';

import '../services/api.dart';

class ScreenWithoutmodel extends StatefulWidget {
  const ScreenWithoutmodel({super.key});

  @override
  State<ScreenWithoutmodel> createState() => _ScreenWithoutmodelState();
}

class _ScreenWithoutmodelState extends State<ScreenWithoutmodel> {

 dynamic SingleData;
 bool isLoading = false;

 _getSingleData(){
  isLoading = true;
  ApiServices().fetchUser().then((value){
    setState(() {
      SingleData = value;
      isLoading = false;
    },);
  }).catchError((error){
    print(error);
    setState(() {
      isLoading = false;
    });
  });
 }

  @override
  initState() {
    super.initState();
    _getSingleData();
  }
  Widget build(BuildContext context) {
    return Scaffold(appBar: 
    AppBar(
      centerTitle: true,
      title: const Text('Flutter API without Model'),
    ),
    body: isLoading == true ?
    const Center(child: CircularProgressIndicator()) :
    Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(SingleData['title'].toString(),style: const TextStyle(fontSize: 20,fontWeight: FontWeight.bold, color: Colors.black),),
        Text(SingleData['body'] ?? 'No Body',style: const TextStyle(fontSize: 16),),
        Text(SingleData['id'].toString(),style: const TextStyle(fontSize: 25,color: Colors.blue),),
    ])
    ,);
  }
}