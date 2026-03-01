import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_chatapp/homepage.dart';
import 'package:flutter_application_chatapp/registerorlogin.dart';

class authgate extends StatelessWidget {
  const authgate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    body: StreamBuilder(builder: (context,snapshot){
      if(snapshot.hasData){
        return home();
      }

      else{
        return registrorlogin();
      }
    },
    stream: FirebaseAuth.instance.authStateChanges(),
   ),



    );
  }
}