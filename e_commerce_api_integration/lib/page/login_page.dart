import 'dart:convert';

import 'package:e_commerce_api_integration/page/singIn_page.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  String name = '';
  final _formKey = GlobalKey<FormState>();
  TextEditingController passwordControler = TextEditingController();
  TextEditingController username = TextEditingController();

  final String url = "http://10.0.2.2:8000/login/";

  void loginUser(String username,String password)async{
    http.Response response = await http.post(Uri.parse(url),
        body:{
          "username": username,
          "password": password,
        });
    try {
      var jsonData = jsonDecode(response.body);
      print(jsonData);
    } catch (e) {
      print(e);
      print("error during Registration");
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        title: Text(
          "LogIn Page",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 30),
                Text(
                  "Welcome$name",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: username,
                  decoration: InputDecoration(
                    hintText: 'Enter User Name',
                    labelText: 'UserName',
                  ),
                  validator: (value){
                    if(value!.isEmpty){
                      return 'User Name Can not be empty';
                    }else{
                      return null;
                    }
                  },
                  onChanged: (value) {
                    name = value;
                    setState(() {});
                  },
                ),
                SizedBox(height: 10),
                TextFormField(
                  obscureText: true,
                  controller: passwordControler,
                  decoration: InputDecoration(
                    hintText: 'Enter Your Password',
                    labelText: 'Password',
                  ),
                  validator: (value){
                    if(value!.isEmpty){
                      return 'Password Can not be empty';
                    }else if(value.length<4){
                      return 'Enter Password more than three characters';
                    }else{
                      return null;
                    }
                  },
                ),
                SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () {
                    if(_formKey.currentState!.validate()){
                      loginUser(username.text, passwordControler.text);
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>MyHomePage()));
                    }

                  },
                  style: TextButton.styleFrom(
                    minimumSize: Size(MediaQuery.of(context).size.width, 60),
                    backgroundColor: Colors.deepPurple,
                  ),
                  child: Text(
                    "LogIn",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 40,),
                Text("Forgot Password",style: TextStyle(
                    color: Colors.deepPurple,
                    fontWeight: FontWeight.bold,
                    fontSize: 18
                ),),
                SizedBox(height: 10,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Don't have an account ?",style: TextStyle(
                        color: Colors.deepPurple,
                        fontWeight: FontWeight.bold,
                        fontSize: 18
                    ),),
                    TextButton(onPressed: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>SingInPage()));
                    }, child:Text("Signin",style: TextStyle(
                        color: Colors.deepPurple,
                        fontWeight: FontWeight.bold,
                        fontSize: 18
                    ),), )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
