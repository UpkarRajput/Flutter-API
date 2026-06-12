import 'dart:convert';

import 'package:filter_api_05/Model/UsersList.dart';
import 'package:http/http.dart' as http;

class Apiservices {

  Future<UsersList?> getUsersList() async{
    try{
      var uri = Uri.parse('https://dummyjson.com/users');
    var response = await http.get(uri);

    if(response.statusCode == 200){
      UsersList model = UsersList.fromJson(jsonDecode(response.body));
      return model;
    }

    }catch(e){
      print(e.toString());
    }
    return null;
    
  }
}