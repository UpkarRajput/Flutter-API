import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:proj_03_nested_dataapi/Model/Multi_dataModel.dart';

class Apiservices {

// response start with {} so we use Model name , if response start with [] so we use List<Model name>

//with model
Future<MultiData?> getMultiData() async{
try{
  var url = Uri.parse('https://dummyjson.com/users');
  var response = await http.get(url);
  if(response.statusCode == 200){
    MultiData model = MultiData.fromJson(json.decode(response.body));
    return model;

    
    // return MultiData.fromRawJson(response.body);


//     return MultiData.fromJson(
//   json.decode(response.body)
// );

  }

}catch(e){
  print(e.toString());
}
  

 return null; 
}



// Without Model
Future<dynamic> getMultiDataWithoutModel() async{
try{
  var url = Uri.parse('https://dummyjson.com/users');
  var response = await http.get(url);
  if(response.statusCode == 200){
  
  final data = jsonDecode(response.body);
  return data;
  }
}catch(e){
  print(e.toString());
}
  

 return null; 
}

}