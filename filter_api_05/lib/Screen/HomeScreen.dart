import 'package:filter_api_05/Model/UsersList.dart';
import 'package:filter_api_05/Services/ApiServices.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
 
//  UsersList? usersList;
 bool isLoading = false;
 
  getData(){
    setState(() {
      isLoading = true;
    });
    Apiservices().getUsersList().then((value){
      setState(() {
        print(value!.users[0].gender);
        _formale(value.users);
        _forFemale(value.users);
        // usersList = value; 
        isLoading = false;
      });

    }).onError((error,StackTrace){
      setState(() {
        isLoading = false;
      });
      print(error.toString());
    });
  }
// for male
  List<User> maleList = [];
  // List<User> _formale(List<User> list){
  //   maleList.clear(); // so no dublicate store
  //   for(var ele in list){
  //     if(ele.gender == 'male'){
  //       maleList.add(ele);
  //     }
  //   }
  //   return maleList;
  // }

  List<User> _formale(List<User> list){ // gender type is enum not a string
  maleList.clear();

  for(var ele in list){
    if(ele.gender == Gender.MALE){
      maleList.add(ele);
    }
  }
  return maleList;
}
// for female
  List<User> femaleList = [];
  // List<User> _forFemale(List<User> list){ // it is for string
  //   femaleList.clear();
  //   for(var ele in list){
  //     if(ele.gender == 'female'){
  //       femaleList.add(ele);
  //     }
  //   }
  //   return femaleList;
  // }

  List<User> _forFemale(List<User> list){ // gender type is enum not a string
  femaleList.clear();

  for(var ele in list){
    if(ele.gender == Gender.FEMALE){
      femaleList.add(ele);
    }
  }
  return femaleList;
}


  @override
  void initState() {
    getData();
    super.initState();
  }





  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber,
          foregroundColor: Colors.green,
          centerTitle: true,
          title: const Text('Filter Api'),
          bottom: const TabBar(
            tabs: [
              Tab(text: "Male"),
              Tab(text: "Female"),
            ],
          ),
        ),
        body: TabBarView( // const can not call methods
          children: [
            // Center(child: Text("Male")),
             _maleUsers(),
            // Center(child: Text("Female")),
            _femaleUsers(),
          ],
        ),
      ),
    );
  }
  _maleUsers(){
    return isLoading == true ? const Center(child: CircularProgressIndicator(),) :
    
    ListView.builder(
      itemCount: maleList.length,
      itemBuilder: (context,index){
        return ListTile(
          leading: CircleAvatar(child: Text((index+1).toString()),),
          title: Text(maleList[index].gender.toString()),
        );
      });
  }

// for female user

  _femaleUsers(){
     return isLoading == true ? const Center(child: CircularProgressIndicator(),) : 
    ListView.builder(
      itemCount: femaleList.length,
      itemBuilder: (context,index){
        return ListTile(
          leading: CircleAvatar(child: Text((index+1).toString()),),
          title: Text(femaleList[index].gender.toString()),
        );
      });
  }
}