// import 'package:flutter/material.dart';
// import 'package:proj_03_nested_dataapi/Model/Multi_dataModel.dart';
// import 'package:proj_03_nested_dataapi/Services/ApiServices.dart';

// class Homescreen extends StatefulWidget {
//   const Homescreen({super.key});

//   @override
//   State<Homescreen> createState() => _HomescreenState();
// }

// class _HomescreenState extends State<Homescreen> {


// // MultiData multiData = MultiData(); // empty model create for store data from api
// MultiData? multiData; // null safety model create for store data from api

// bool isLoading = false;

// _getData(){
//   isLoading = true;
//   Apiservices().getMultiData().then((value){
//     setState(() {
//       multiData = value;
//       isLoading = false;
//     });
//   }).catchError((e){
//     print(e.toString());
//   });
// }

// @override
// initState(){
//   _getData();
//   super.initState();
//   }


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.pink,
//         centerTitle: true,
//         title: const Text("Home"),
//       ),
//       // we can show list data in listview builder , if data in this {} we can not use listview builder
//       body: isLoading
//     ? const Center(
//         child: CircularProgressIndicator(),
//       )
//     : multiData == null
//     ? const Center(
//          child: Text("No Data Found"),
//       ) :
//       Column(
//         children: [
//           Text(multiData!.total.toString(),style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.black),),
//           Text(multiData!.limit.toString(),style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.black),),
//           Text(multiData!.skip.toString(),style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.black),),
        
//         Expanded(
//           child: ListView.builder(
//             // users is a list
//             itemCount: multiData!.users!.length,
//             itemBuilder: (context,index){
//               return Card(
//                 child: ListTile(
//                   title: Text(multiData!.users![index].address.city.toString()),
//                   subtitle:Text(multiData!.users![index].company.department.toString()),
//                 ),
//               );

//             },
//           ))
//         ],
//       )
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:proj_03_nested_dataapi/Model/Multi_dataModel.dart';
import 'package:proj_03_nested_dataapi/Services/ApiServices.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  MultiData? multiData;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _getData();
  }

  void _getData() {
    Apiservices().getMultiData().then((value) {
      setState(() {
        multiData = value;
        isLoading = false;
      });

      print("Total Users: ${value?.users.length}");
      print("First User: ${value?.users.first.firstName}");
    }).catchError((e) {
      print("ERROR => $e");

      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        centerTitle: true,
        title: const Text("Home"),
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : multiData == null
              ? const Center(
                  child: Text("No Data Found"),
                )
              : Column(
                  children: [
                    Text(
                      "Total : ${multiData!.total}",
                      style: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Limit : ${multiData!.limit}",
                      style: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Skip : ${multiData!.skip}",
                      style: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),

                    Expanded(
                      child: ListView.builder(
                        itemCount: multiData!.users.length,
                        itemBuilder: (context, index) {
                          final user = multiData!.users[index];

                          return Card(
                            margin: const EdgeInsets.all(8),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundImage:
                                    NetworkImage(user.image),
                              ),
                              title: Text(
                                "${user.firstName} ${user.lastName}",
                              ),
                              subtitle: Text(
                                "${user.address.city} • ${user.company.department}",
                              ),
                              trailing: Text(
                                user.age.toString(),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
    );
  }
}