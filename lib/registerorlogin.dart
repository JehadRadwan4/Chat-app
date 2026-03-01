import 'package:flutter/material.dart';
import 'package:flutter_application_chatapp/loginpage.dart';
import 'package:flutter_application_chatapp/register.dart';

class registrorlogin extends StatefulWidget {
  const registrorlogin({super.key});

  @override
  State<registrorlogin> createState() => _registrorloginState();
}

class _registrorloginState extends State<registrorlogin> {
  bool showloginpage=true;

  void togglePages(){
    setState(() {
      showloginpage=!showloginpage;
    });
  }
  @override
  Widget build(BuildContext context) {
    if(showloginpage){
      return loginpage(onTap: togglePages,);
      
    }
    else{
      return registerpage(onTap:togglePages);
    }

  }
}