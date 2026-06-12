import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/User.dart';

class ApiServices{

// With model
Future<User?> getUser() async{
  try{
    var url = Uri.parse('https://jsonplaceholder.typicode.com/posts/2');
    var response = await http.get(url);
    if(response.statusCode == 200){
      User user = User.fromJson(jsonDecode(response.body));
      return user;
    }
  }catch(e){
    print(e.toString());
  }
  return null;
}

// Without model
Future<dynamic> fetchUser() async{
  try{
    var url = Uri.parse('https://jsonplaceholder.typicode.com/posts/2');
    var response = await http.get(url);
    if(response.statusCode == 200){
     final body = response.body;
     final data = jsonDecode(body);
      return data;
    }
  }catch(e){
    print(e.toString());
  }
  return null;
}

}