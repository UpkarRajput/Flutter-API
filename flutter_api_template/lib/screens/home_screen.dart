import 'package:flutter/material.dart';
import 'package:flutter_api_template/models/post_model.dart';
import 'package:flutter_api_template/services/Api_services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
      // Call API when screen loads , If you want to call an API when the screen loads, you should use a StatefulWidget.
// Model variable to store API data.
Post? post;

// Used to show/hide loading indicator while API is running.
bool isLoading = false;

_getSinglePost() {
  // Start loading.
  isLoading = true;

  // Call API.
  ApiServices().fetchPost().then((value) {
    setState(() {
      // Store API response in the model variable.
      post = value;

      // Stop loading.
      isLoading = false;
    });
  }).catchError((error) {
    print(error);

    setState(() {
      // Stop loading if an error occurs.
      isLoading = false;
    });
  });
}

@override
void initState() {
  super.initState();

  // Call API automatically when screen opens.
  _getSinglePost();
}
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter API'),
      ),
      body: isLoading == true ?
      const Center(child: CircularProgressIndicator()) :
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children:[
         Text(post!.userId.toString(), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue)),
         Text(post!.title.toString(), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
         Text(post!.body.toString(), style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.yellow)),

        ]
      )
    );
  }
}

/*
1. Create a variable (post) to store API data.
2. Create a loading variable (isLoading).
3. When API starts → isLoading = true.
4. Call the API.
5. If data comes successfully → save it in post.
6. Stop loading (isLoading = false).
7. If error occurs → stop loading and print error.
8. initState() runs when screen opens.
9. Call _getSinglePost() inside initState() to fetch data automatically.
*/