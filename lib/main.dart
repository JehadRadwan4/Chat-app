import 'package:flutter/material.dart';
import 'package:flutter_application_chatapp/authgate.dart';
import 'package:flutter_application_chatapp/h.dart';
import 'package:flutter_application_chatapp/loginpage.dart';
import 'package:flutter_application_chatapp/messaging.dart';
import 'package:flutter_application_chatapp/notification_page.dart';
import 'package:flutter_application_chatapp/register.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

final navigatorKey=GlobalKey<NavigatorState>();
void main() async{
  
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await FirebaseApi().initNotifaction();
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     debugShowCheckedModeBanner: false,
      home:authgate(),
      navigatorKey: navigatorKey,
      routes: {
        
        "register":(context) => registerpage(),
        "login":(context) => loginpage(),
        "notification":(context)=>Notification_page()
      },
    );
  }
}

