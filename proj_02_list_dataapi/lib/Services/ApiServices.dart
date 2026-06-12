import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:proj_02_list_dataapi/Model/post.dart';

class Apiservices {
// i have a list model and i made it nullable , because i want to return null if there is an error in api calling and if there is no error then i will return the list of post model data
Future<List<Post>?> getPostApi() async{ // with Model
  try{
    var url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    var response = await http.get(url);
    if(response.statusCode == 200){

      List<Post> model = List<Post>.from(json.decode(response.body).map((x) => Post.fromJson(x)));
      return model;

    }
  }catch(e){
    print(e.toString());
  }
  return null;
}


// without model
Future<dynamic> getPostApiwithoutModel() async{ // without Model
  try{
    var url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    var response = await http.get(url);
    if(response.statusCode == 200){

      final model = jsonDecode(response.body);
      return model;
    }
  }catch(e){
    print(e.toString());
  }
  return null;
}

}