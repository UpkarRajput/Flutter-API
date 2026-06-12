import 'dart:convert';

import 'package:flutter_api_template/models/post_model.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  // manage multiple api here


// With Model
// if i have list we write list instead of post , and library will be imported because we write post in the future and it will be imported in the post model file
Future<Post?> fetchPost() async {  // we are using future because we want to wait for the response from the API and then return the post object, and we are using post? because we want to return null if there is an error in the API call.
  try{
    var url = Uri.parse('https://jsonplaceholder.typicode.com/posts/1');
    var response = await http.get(url);
    if(response.statusCode == 200){
// Convert JSON response into a Post model object.
Post post = Post.fromJson(jsonDecode(response.body));
// Return the Post object.
return post;
  }
  }catch(e){
    print(e.toString());
  }
  return null; // Return null if there is an error in the API call.
}





// Without Model
Future<dynamic> fetchWithoutModelPost() async {
  try {
    var url = Uri.parse('https://jsonplaceholder.typicode.com/posts/1');
    var response = await http.get(url);

    if (response.statusCode == 200) {
      final body = response.body;
      final data = jsonDecode(body);
      return data;
    }
  } catch (e) {
    print(e.toString());
  }

  return null;
}
}