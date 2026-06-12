import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:login_post_api/Model/LoginModel.dart';

class Apiservices {

 // With Model
  Future<LoginModel?> LoginWithModel(String username, String password) async {

try{
      var url = Uri.parse("https://dummyjson.com/auth/login");
    var response = await http.post(url,body: {
  "username": username,
  "password": password
});
    if(response.statusCode == 200){
      LoginModel model = LoginModel.fromJson(jsonDecode(response.body));
      return model;
    }
    return null;

}catch(e){
  print(e.toString());
}
  }



  // Without Model
    Future<dynamic> LoginWithoutModel(String username, String password) async {

try{
      var url = Uri.parse("https://dummyjson.com/auth/login");
    var response = await http.post(url,body: {
  "username": username,
  "password": password
});
    if(response.statusCode == 200){
      final model = jsonDecode(response.body);
      return model;
    }
    return null;

}catch(e){
  print(e.toString());
}
  }
}