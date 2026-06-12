import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:upload_image_04/Services/ApiServices.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {

  String uploadImage = "";
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Android, ios & web"),),
      body:Center(
        child: isLoading == true ? Center(child: CircularProgressIndicator(),) :
         Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            uploadImage == ""? SizedBox() : 
            Container(
              height: 200,width: 100,
             decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(uploadImage),
            fit: BoxFit.cover,
          ),
        ),
            ),
            ElevatedButton(onPressed: () async{
              final ImagePicker picker = await ImagePicker();
              final XFile? image = await picker.pickImage( source: ImageSource.camera,);
            
              if(image != null){
                setState(() {
                  isLoading = true;
                });
                Uint8List bytes =await image.readAsBytes();
                ApiServices().uploadImage(bytes, image.name).then((value){
                  print(value.toString());
                  setState(() {
                    uploadImage = value['location'].toString();
                    isLoading = false;
                  });
            
                }).onError((error,StackTrace){
                  setState(() {
                    isLoading = false;
                  });
                  print(error.toString());
                });
            
              }
            
            
            }, child: Text("Upload"),style: ElevatedButton.styleFrom(backgroundColor: Colors.blue,foregroundColor: Colors.white), ),
          ],
        ),
      ) ,
    );
}
}