import 'package:flutter/material.dart';
import 'package:flutter_application_chatapp/UserTile.dart';
import 'package:flutter_application_chatapp/auth_services.dart';
import 'package:flutter_application_chatapp/chatservices.dart';

class Blockeduserpage extends StatelessWidget {
   Blockeduserpage({super.key});
  final Chat_services chat_service=Chat_services();
  final auth_services auth_service=auth_services();
   void showunblockedbox(BuildContext context,String userid){
showDialog(context: context, builder: (context)=>
AlertDialog(title: Text("UnBlocked User"),
  content: Text("Are You sure you want to UnBlock this user?"),
  actions: [
    TextButton(onPressed: (){Navigator.pop(context);}, child: Text("Cancel")),

    TextButton(onPressed: (){
      chat_service.unBlocktUser(userid);

      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("User UnBlocked")));
      }, child: Text("UnBlock"))
  ],));
   }
  @override
  Widget build(BuildContext context) {
    final String userid=auth_service.getCurrentUser()!.uid;
    return Scaffold(
      appBar: AppBar(title: Text("Blocked Users"),actions: [],),

      body: StreamBuilder<List<Map<String,dynamic>>>(stream: chat_service.GetBlockedUsersStream(userid),
      builder: (context, snapshot) {
        if(snapshot.hasError){
          return Center(
            child: Text("Error Loding"),
          );
        }

        if(snapshot.connectionState==ConnectionState.waiting){
          return Center(
            child: CircularProgressIndicator(),
          );
        }

        final blocheduser=snapshot.data?? [];

        //no users
        if(blocheduser.isEmpty){
          return Center(
            child: Text("No Blocked Users"),
          );
        }

        return ListView.builder(
          itemCount: blocheduser.length,
          itemBuilder: (context, index) {
          final user =blocheduser[index];
          
         // return UserTile(onTap: (){showunblockedbox(context,user['uid']);}, text: user["email"],imag: user["imagelink"],);
        },);
      },),
    );
  }
}