import 'package:flutter/material.dart';
import 'package:flutter_api_template/services/Api_services.dart';
class Screenwithoutmodel extends StatefulWidget {
  const Screenwithoutmodel({super.key});

  @override
  State<Screenwithoutmodel> createState() => _ScreenwithoutmodelState();
}

class _ScreenwithoutmodelState extends State<Screenwithoutmodel> {


dynamic singlePost; // use dynamic variable singlePost to store the API response without using a model, because we are not using a model to parse the API response, we will store the response in a dynamic variable and then we can use it in the UI.
bool isLoading = false; // use isLoading variable to show a loading indicator while the API is being called, and hide it when the API call is completed, because we want to show the user that the API call is in progress and prevent them from interacting with the UI until the API call is completed.
// we create a funtion _getWithoutModelPost then call in the init state to call the API when the screen loads, and we use the ApiServices class to call the fetchWithoutModelPost function which is defined in the Api_services.dart file, and we use then to get the response from the API and store it in the singlePost variable, and we use catchError to catch any error that occurs during the API call and print it in the console.
_getWithoutModelPost() {
  isLoading = true; // Start loading.
  ApiServices().fetchWithoutModelPost().then((value) {
   setState(() {
   singlePost = value;
    isLoading = false; // Stop loading.
   });
  
  }).catchError((error) {
    print(error);
    setState(() {
      isLoading = false; // Stop loading if an error occurs.
    });
  });

}

@override
void initState() {
  super.initState();
  _getWithoutModelPost();
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Flutter API'),
      ),
      body: isLoading == true ?
      Center(
        child: CircularProgressIndicator(),) :
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(singlePost["userId"].toString(),style: TextStyle(color: Colors.green),),
            Text(singlePost["title"].toString(),style: TextStyle(color: Colors.pink),),
            Text(singlePost["body"].toString(),style: TextStyle(color: Colors.yellow),),

          ],
        )
    );
  }
}
