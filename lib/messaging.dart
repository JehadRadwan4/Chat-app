import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_application_chatapp/main.dart';
import 'package:flutter_application_chatapp/message.dart';

class FirebaseApi{
  final Firebasemessaging=FirebaseMessaging.instance;

  Future <void> initNotifaction()async{
    await Firebasemessaging.requestPermission();

    final fCMTToken=await Firebasemessaging.getToken();

    print('Token:$fCMTToken');
    initpushNotification();

  }

  void handleMessage(RemoteMessage? message){
    if(message==null)return ;
   
    navigatorKey.currentState?.pushNamed("notification",arguments: message);
    message.from;
  }

  Future initpushNotification() async{

    FirebaseMessaging.instance.getInitialMessage().then((value) => null);
    FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);
  }
  

  
}