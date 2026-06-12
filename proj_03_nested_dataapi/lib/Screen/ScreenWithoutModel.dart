import 'dart:math';

import 'package:flutter/material.dart';
import 'package:proj_03_nested_dataapi/Services/ApiServices.dart';

class Screenwithoutmodel extends StatefulWidget {
  const Screenwithoutmodel({super.key});

  @override
  State<Screenwithoutmodel> createState() => _ScreenwithoutmodelState();
}

class _ScreenwithoutmodelState extends State<Screenwithoutmodel> {

  dynamic multiData;

   bool isLoading = false;

  _getMultiData(){
    isLoading = true;
    Apiservices().getMultiDataWithoutModel().then((value) {
      setState(() {
        multiData = value;
        isLoading = false;
      });
    }).catchError((error, stackTrace) {
  setState(() {
    isLoading = false;
  });

  print(error);
});
  }

  @override
  void initState() {
    _getMultiData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true,backgroundColor: Colors.grey, title: Text("Without Model",style: TextStyle(color: Colors.amberAccent),),),
    body: isLoading == true ? const Center(child: CircularProgressIndicator(),) :  multiData == null
        ? const Center(child: Text("No Data")) :
         Column(
          children: [
            // so we dont create model so we have to write the correct name whom we want to access in a square bracket.
            Text(multiData["total"].toString(),style: TextStyle(color: Colors.amber,fontSize: 20),),
            Text(multiData["skip"].toString(),style: TextStyle(color: Colors.green,fontSize: 20)),
            Text(multiData["limit"].toString(),style: TextStyle(color: Colors.pink,fontSize: 20)),

            Expanded(child: ListView.builder(
              itemCount: multiData["users"].length,
              itemBuilder: (context,index){
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(backgroundColor: Colors.pink,
                    child:Text(multiData["users"][index]["id"].toString()),),
                    title: Text(multiData["users"][index]["firstName"].toString()) ,
                    subtitle: Text(multiData["users"][index]["age"].toString()),
                    
                  ),
                );
              }))
          ],

          
         )
         

    
    );
  }
}