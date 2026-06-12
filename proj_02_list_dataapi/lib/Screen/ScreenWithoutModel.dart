import 'package:flutter/material.dart';
import 'package:proj_02_list_dataapi/Services/ApiServices.dart';

class Screenwithoutmodel extends StatefulWidget {
  const Screenwithoutmodel({super.key});

  @override
  State<Screenwithoutmodel> createState() => _ScreenwithoutmodelState();
}

class _ScreenwithoutmodelState extends State<Screenwithoutmodel> {


//   dynamic postList = []; // we make a dynamic variable to store the data of post model and we make it empty because we will fill it with the data of post model
//   bool isLoading = false;
// _getPost(){
//   isLoading = true;
//   Apiservices().getPostApiwithoutModel().then((value){
//     setState(() {
//       postList = value; // we fill the postlist with the data of post model
//       isLoading = false;
//     });
//   }).onError((error, stackTrace){
//     print(error.toString());
//   });
// }


//   @override
//   initState() {
//     super.initState();
//     _getPost();
//   }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar( centerTitle: true,
        title: Text("Without Model"),),
        // body: isLoading == true? Center(child: CircularProgressIndicator(),):
        // ListView.builder(itemCount: postList.length, // length of the list of post model
        //  itemBuilder: (context, index){
        //   return Card(
        //     margin: EdgeInsets.all(10),
        //     child: ListTile(
        //       leading: Text(postList[index]['id'].toString()), // we use userId of post model as leading of list tile and we convert it to string because it is int
        //       title: Text(postList[index]['title'].toString()), 
        //       subtitle: Text(postList[index]['body'].toString()),
        //     )
        //   );
        // })


      // using future builder
        body: FutureBuilder(
          future: Apiservices().getPostApiwithoutModel(),
          builder: (context,snapshot){
            if(snapshot.hasData){
              return ListView.builder(
                itemCount: snapshot.data.length,
                itemBuilder:(context,index){
                  return Card(
                    margin: EdgeInsets.all(10),
                    child: ListTile(
                      leading: Text(snapshot.data[index]['id'].toString(),style: TextStyle(fontSize: 16,color: Colors.blue),), // we use userId of post model as leading of list tile and we convert it to string because it is int
                      title: Text(snapshot.data[index]['title'].toString(),style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.pink),), 
                      subtitle: Text(snapshot.data[index]['body'].toString(),style: TextStyle(fontSize: 16,color: Colors.green),),
                    )
                  );
                } );


            }else{
              return Center(child: CircularProgressIndicator(),);
            }
          },) ,
      );
  }
}