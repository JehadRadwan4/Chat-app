import 'dart:io';
import 'dart:math';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class pic extends StatefulWidget {
  const pic({super.key});

  @override
  State<pic> createState() => _picState();
}

class _picState extends State<pic> {
  XFile? image;
  UploadTask? uploadTask;

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: 
    Column(children: [InkWell(onTap: ()async {
       final pic=await ImagePicker().pickImage(source: ImageSource.gallery);
       if(pic!=null){
           image=pic;
           setState(() {
             
           });
       }
    },child: image==null?const
    CircleAvatar(radius: 64,): Image.file(File(image!.path),height: 40,width: 40,)),
    MaterialButton(onPressed: ()async{
      final ref=FirebaseStorage.instance.ref().child("ProfileImage/${image?.name}");
    uploadTask=  ref.putFile(File(image!.path));
    final snapshot=await uploadTask!.whenComplete(() => null);
    final downloadUrl=await snapshot.ref.getDownloadURL();
    //log("URL: $downloadUrl");

    },child: Text("Save"),)


   ],),);
  }
}