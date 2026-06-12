import 'package:create_post_api/Model/CreatePost.dart';
import 'package:create_post_api/Screen/PostScreen.dart';
import 'package:create_post_api/Services/ApiServices.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {

  CreatePost? _createPost;
  bool isLoading = false;
  
  TextEditingController title = TextEditingController();
  TextEditingController body = TextEditingController();
  TextEditingController userid = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _createPost == null ? Text("Create Post Api") : Text("Create Post Api ${_createPost?.id}"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: title,
              decoration: const InputDecoration(
              hint: Text("title"),
            ),),
        
            SizedBox(height: 20,),
        
            TextField(
              controller: body,  
              decoration: const InputDecoration(
              hint: Text("body"),
            ),),
        
            SizedBox(height: 20,),
        
            TextField(
              controller: userid,
              decoration: const InputDecoration(
              hint: Text("userId"),
            ),),

            SizedBox(height: 30,),

            SizedBox(
              height: 50,width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: (){
                  setState(() {
                     isLoading = true;
                  });
                  Apiservices().getCreatePost(title.text.toString(),body.text.toString(),int.parse(userid.text)).then((value){
                    setState(() {
                       isLoading = false;
                      _createPost = value;
                      print(value?.title);
print(value?.body);
print(value?.userId);
print(value?.id);

                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Postscreen(
                        title : _createPost!.title,
                        body : _createPost!.body,
                        userId : _createPost!.userId


                      )));


                    });
                  });
                }, child: isLoading == true? 
                Center(child: CircularProgressIndicator(color: Colors.white,),)
                : Text("Submit")),
            ),
        
          ],
        ),
      ),
    );
  }
}