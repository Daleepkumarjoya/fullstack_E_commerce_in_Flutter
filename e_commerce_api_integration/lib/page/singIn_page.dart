import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'login_page.dart';

class SingInPage extends StatefulWidget {
  const SingInPage({super.key});

  @override
  State<SingInPage> createState() => _SingInPageState();
}

class _SingInPageState extends State<SingInPage> {
  String name = '';
  TextEditingController passwordControler = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController username = TextEditingController();
  final _formKey = GlobalKey<FormState>();


  final String url = "http://10.0.2.2:8000/register/";
  void registerUser(String username,String email,String password)async{
    http.Response response = await http.post(Uri.parse(url),
        body:{
          "username": username,
          "email": email,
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
          "SignIn Page",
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
                  controller: email,
                  decoration: InputDecoration(
                    hintText: 'Enter Your Email Please',
                    labelText: 'Email',
                  ),
                  validator: (value){
                    if(value!.isEmpty){
                      return 'Email Can not be empty';
                    }else{
                      return null;
                    }
                  },
                ),
                SizedBox(height: 10),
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
                  controller: passwordControler,
                  obscureText: true,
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
                SizedBox(height: 10),
                TextFormField(
                  controller: confirmPassword,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: 'Enter Same Password here',
                    labelText: 'Confirm Password',
                  ),
                  validator: (value){
                    if(value!.isEmpty){
                      return 'Password Can not be empty';
                    }else if(value.length<4){
                      return 'Enter Password more than three characters';
                    }else if(passwordControler.text != confirmPassword.text){
                      return 'Password must be same';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () {
                    if(_formKey.currentState!.validate()){
                      registerUser(username.text, email.text, passwordControler.text);
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
                    }
                  },
                  style: TextButton.styleFrom(
                    minimumSize: Size(MediaQuery.of(context).size.width, 60),
                    backgroundColor: Colors.deepPurple,
                  ),
                  child: Text(
                    "SignIn",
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
                    Text(" Already have an account ?",style: TextStyle(
                      color: Colors.deepPurple,
                      fontWeight: FontWeight.bold,
                      fontSize: 18
                    ),),
                    TextButton(onPressed: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginPage()));
                    }, child:Text("Login",style: TextStyle(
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
