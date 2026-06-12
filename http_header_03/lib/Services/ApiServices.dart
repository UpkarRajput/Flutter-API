import 'dart:convert';

import 'package:http/http.dart' as http;

class Apiservices {

// we can also pass the token in function String token

  Future<dynamic> getUserDetails() async{
    try{
      String token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOjEsImlhdCI6MTc4MTE5MDIxOSwiZXhwIjoxNzgyOTE4MjE5fQ.ThYuPXVsFRpIn34Alcm3r1NW4khCxgygXa7Xbag8_r8";
    var url = Uri.parse('https://api.escuelajs.co/api/v1/auth/profile');
    var response = await http.get(url,headers: {
      ////JWT token in the request header.
      "Authorization": "Bearer $token"
    });
    if(response.statusCode == 200){
      final body = response.body;
      final data = jsonDecode(body);
      return data;
    }else{
      return null;
    }
    }catch(e){
      print(e.toString());
      return null;
    }
  }
}