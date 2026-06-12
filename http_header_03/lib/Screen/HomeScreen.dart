import 'package:flutter/material.dart';
import 'package:http_header_03/Services/ApiServices.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {

dynamic getData;

bool isLoading = false;

getUserDetail(){
  setState(() {
  isLoading = true;
});
  Apiservices().getUserDetails().then((value){
    setState(() {
      getData = value;
      isLoading = false;
    });
  }).onError((error,StackTrace){
    setState(() {
      isLoading = false;
    });
    print(error);
  });
}

@override
  void initState() {
    getUserDetail();
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        centerTitle: true,
        title: Text('Http Header'),
      ),
      body: Center(
        child: isLoading == true ? Center(child: CircularProgressIndicator(),) :  getData == null
          ? const Center(
              child: Text('No Data Found'),
            ):
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(getData["name"].toString(),textScaleFactor: 2,),
            Text(getData["email"].toString(),textScaleFactor: 2,),
            Text(getData["password"].toString(),textScaleFactor: 2,),
        
        
          ],
        ),
      )
    );
  }
}