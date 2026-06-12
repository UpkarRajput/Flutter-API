import 'dart:convert';

import 'package:create_post_api/Model/CreatePost.dart';
import 'package:http/http.dart' as http;

class Apiservices {

Future<CreatePost?> getCreatePost(String title,String body,int userId) async{
  try{
    var url = Uri.parse("https://jsonplaceholder.typicode.com/posts");
    var response = await http.post(url,headers: {
          "Content-Type": "application/json",
        },body: jsonEncode({
  "title": title,
  "body": body,
  "userId": userId
}));
    if(response.statusCode == 201){
      CreatePost model = CreatePost.fromJson(jsonDecode(response.body));
      return model;
    }

  }catch(e){
    print(e.toString());
  }
  
  
  
  
  
  return null;
}

}
