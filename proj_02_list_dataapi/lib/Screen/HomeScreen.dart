import 'package:flutter/material.dart';
import 'package:proj_02_list_dataapi/Model/post.dart';
import 'package:proj_02_list_dataapi/Services/ApiServices.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {

  List<Post> postlist = []; // we make a list of post model to store the data of post model and we make it empty because we will fill it with the data of post model
 bool isLoading = false;
_getPost(){
  isLoading = true;
  // api hit hogi aur jo bhi value milegi usko postlist me fill kar denge
  Apiservices().getPostApi().then((value){
    setState(() {
      postlist = value!; // we fill the postlist with the data of post model and we use ! because we know that there is no error in api calling and there is data in postlist
      isLoading = false;
    });
  });
}

@override
void initState() {
  super.initState();
  _getPost();
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(centerTitle: true, title: Text("List api"),),
    body: isLoading == true?
    Center(child: CircularProgressIndicator(),):
    ListView.builder(itemCount: postlist.length, // length of the list of post model
     itemBuilder: (context, index){
      return Card(
        margin: EdgeInsets.all(10),
        child: ListTile(
          leading: Text(postlist[index].id.toString()), // we use userId of post model as leading of list tile and we convert it to string because it is int
          title: Text(postlist[index].title.toString()), 
          subtitle: Text(postlist[index].body.toString()),
        )
      );
    })
    );
  }
}