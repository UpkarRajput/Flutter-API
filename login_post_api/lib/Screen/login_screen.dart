import 'package:flutter/material.dart';
import 'package:login_post_api/Model/LoginModel.dart';
import 'package:login_post_api/Screen/HomeScreen.dart';
import 'package:login_post_api/Services/ApiServices.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> { 

  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();

  // LoginModel loginmodel = LoginModel();
  LoginModel? loginmodel;
  // loader = it is use in onPress for circularprogress Indicator
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true,
// if accessToken can be null or empty in that case it show Login api or if its not then show the data
       title: loginmodel?.accessToken == null || loginmodel?.firstName == ""? const Text("Login Api ") : Text("Login Post Api ${loginmodel?.firstName}"),
       ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(10),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: username,
                decoration:const InputDecoration(
                  hintText: "Enter Username",
                ),
              ),
              SizedBox(height: 20,),
          
              TextField(
                controller: password,
                decoration:const InputDecoration(
                  hintText: "Enter Password",
                ),
              ),
          
              SizedBox(height: 20,),
          
              SizedBox(
                height: 50, width: double.infinity,
                child: ElevatedButton(
            onPressed: () {
              setState(() {
                isLoading = true;
              });

              // With Model
              Apiservices().LoginWithModel(username.text.toString(), password.text.toString()).then((value){
                setState(() {

                  loginmodel = value!;
                  isLoading = false;
                  print(loginmodel!.accessToken);

// we can display this thing on the appbar of the login screen and by using navigator we can also display on new page.
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Homescreen(
                    token : loginmodel!.accessToken.toString(),
                    name : loginmodel!.firstName.toString(),
                  ),
                  
                  ));
                });

              }).onError((error, stackTrace) {
                  isLoading = false;
                print(error);
              },);


              // Without Model
            //     Apiservices().LoginWithoutModel(username.text.toString(), password.text.toString()).then((value){
            //     setState(() {
            //       isLoading = false;
            //       print(value["accessToken"]);

            //       Navigator.push(context, MaterialPageRoute(builder: (context)=>Homescreen(
            //         token : value["accessToken"].toString(),
            //         name : value["firstName"].toString()
            //       )
            //       ));
            //     });

            //   }).onError((error, stackTrace) {
            //     isLoading = false;
            //     print(error);
            //   },);
                
              
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
                vertical: 15,
              ),
            ),
            child: isLoading == true ? 
            Center(child: CircularProgressIndicator(color: Colors.white,),) :
            const Text("Login"),
          )
              )
            ],
          ),
        ),
      ),
    );
  }
}