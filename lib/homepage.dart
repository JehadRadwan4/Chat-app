import 'dart:typed_data';
import 'package:flutter_application_chatapp/Uploadimage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_chatapp/UserTile.dart';
import 'package:flutter_application_chatapp/auth_services.dart';
import 'package:flutter_application_chatapp/chat_Page.dart';
import 'package:flutter_application_chatapp/chatservices.dart';
import 'package:flutter_application_chatapp/image.dart';
import 'package:flutter_application_chatapp/searcheDelegate.dart';
import 'package:flutter_application_chatapp/settingpage.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:convert';

final Chat_services chat_service=Chat_services();
final auth_services auth_service=auth_services();

class home extends StatefulWidget {
   home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  Uint8List ? imag;
void logout(){
  final authservice=auth_services();
  authservice.signout();
}



  @override
  Widget build(BuildContext context) {
    return  Scaffold(
   appBar: AppBar(title: Text("Contacts",style: TextStyle(color: Colors.black,fontSize: 26),),backgroundColor: const Color.fromARGB(255, 159, 204, 240),foregroundColor: const Color.fromARGB(255, 29, 114, 184),elevation: 0,toolbarHeight: 110,
   actions: [IconButton(onPressed: (){}, icon: Icon(Icons.search,size: 30,))],),
   
   drawer:Drawer(child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
    Column(children: [
      

    Padding(
      padding: EdgeInsets.only(left :25),
      child: ListTile(
        title: Text("H O M E"),
        leading: Icon(Icons.home),
        onTap: () {
          Navigator.pop(context);
        },),
    ),

    Padding(
      padding: EdgeInsets.only(left :25),
      child: ListTile(
        title: Text("S E T T I N G S"),
        leading: Icon(Icons.settings),
        onTap: () {
           Navigator.push(context, MaterialPageRoute(builder: (context)=>Settingpage()));
        },
        ),
    ),


   
],),
    Padding(
      padding: EdgeInsets.only(left :25,bottom: 25),
      child: ListTile(
        title: Text("L O G O U T"),
        leading: Icon(Icons.logout),
        onTap: () {
         logout();
        },),
    )



   ],),),



  body: Container(decoration: BoxDecoration(color:const Color.fromARGB(255, 159, 204, 240) ),child: Container(
    child: builderUsersList() ,
    decoration: BoxDecoration(
      
      color: Colors.white,
      borderRadius: BorderRadius.only(topLeft: Radius.circular(40),topRight: Radius.circular(40)) ),),)





    );
  }
}







Widget builderUsersList(){

return StreamBuilder(
  stream: chat_service.getUsersStreamExceptBlocked(),
  builder: ((context, snapshot) {

    //error
    if(snapshot.hasError){
      return Text("Error");
    }

    //looding
    if(snapshot.connectionState==ConnectionState.waiting){
      return Text("Looding...");
    }

    //return list view

    return ListView(children: 
      snapshot.data!.map<Widget>((userdata) => builderUsersListitem(userdata,context)).toList(),
    
    );
    
  }));

//build individual list tile for user



}






Widget builderUsersListitem(Map<String, dynamic> userdata, BuildContext context) {
  if (userdata["email"] != auth_service.getCurrentUser()!.email) {
    return UserTile(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => chat_Page(
              reciever_email: userdata["email"],
              recieverID: userdata['uid'],
              imageUrl: userdata['imagelink'],
              nickname: userdata['nickname'],
            ),
          ),
        );
      },
      text: userdata["nickname"] ?? 'No name',
      imageUrl: userdata['imagelink'],
    );
  } else {
    return Container(); // Return an empty container for the current user
  }
}
