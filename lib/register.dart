import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_chatapp/Uploadimage.dart';
import 'package:flutter_application_chatapp/auth_services.dart';
import 'package:flutter_application_chatapp/image.dart';
import 'package:flutter_application_chatapp/loginpage.dart';
import 'dart:typed_data';
import 'package:image_picker/image_picker.dart';
 XFile? image;
  UploadTask? uploadTask;
class registerpage extends StatefulWidget {

  final  void Function ()?onTap;
  registerpage({super.key,this.onTap});

  @override
  State<registerpage> createState() => _registerpageState();
}

class _registerpageState extends State<registerpage> {
void selectimage() async{
final pic=await ImagePicker().pickImage(source: ImageSource.gallery);
       if(pic!=null){
           
           setState(() {
             image=pic;
           });
       }
}

void saveProfile() async{
 final ref=FirebaseStorage.instance.ref().child("ProfileImage/${image?.name}");
    uploadTask=  ref.putFile(File(image!.path));
    final snapshot=await uploadTask!.whenComplete(() => null);
    final downloadUrl=await snapshot.ref.getDownloadURL();
}
 

late String email,password,confirm,nickname;

  void register(BuildContext context){
    final authservice=auth_services();
    
    if(password==confirm){
      try {
        authservice.signUnWithEmailAndPassword(email, password,image!,nickname);
        
      } catch (e) {
        showDialog(context: context, builder: (context)=>AlertDialog(title: Text(e.toString()),));
      }
    }

    else{
      showDialog(context: context, builder: (context)=>AlertDialog(title: Text("Password don't match"),));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(mainAxisAlignment: MainAxisAlignment.center,
        children: [
        
       
       
  Column(children: [InkWell(onTap: ()async {
       final pic=await ImagePicker().pickImage(source: ImageSource.gallery);
       if(pic!=null){
          
           setState(() {
               image=pic;
           });
       }
    },child: image==null?const
    CircleAvatar(radius: 64,child: Icon(Icons.person),): CircleAvatar(radius: 64,backgroundImage: FileImage(File(image!.path)) ,))]),
      SizedBox(height: 25,),
       TextFormField(
          onChanged: (value) {
            nickname=value;
          },
          decoration: InputDecoration(enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.black)

        ),
        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.black)),
        fillColor: Colors.cyanAccent,
        filled: true,
        hintText: "Nick Name"
        ),),

        

        TextFormField(
          onChanged: (value) {
            email=value;
          },
          decoration: InputDecoration(enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.black)

        ),
        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.black)),
        fillColor: Colors.cyanAccent,
        filled: true,
        hintText: "Email"
        ),),

        TextFormField(
          onChanged: (value) {
            password=value;
          },
          
          obscureText: true,
          decoration: InputDecoration(enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.black)

        ),
        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.black)),
        fillColor: Colors.cyanAccent,
        filled: true,
        hintText: "Password"
        ),),

        TextFormField(
          onChanged: (value) {
            confirm=value;
          },
          
          obscureText: true,
          decoration: InputDecoration(enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.black)

        ),
        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.black)),
        fillColor: Colors.cyanAccent,
        filled: true,
        hintText: "Confirm Password"
        ),),


        SizedBox(height: 25,),

        MaterialButton(onPressed: (){register(context);},child: Text("Register"),),
        
        SizedBox(height: 10,),
        Row(mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Text("Already have an account?"),
          GestureDetector(onTap:widget.onTap,child:Text("login Now!",style: TextStyle(fontWeight: FontWeight.bold),), ),
          
        ],)



      ],),
    );
  }
}