import 'dart:io';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
 final FirebaseStorage storage=FirebaseStorage.instance;
final FirebaseFirestore firestore=FirebaseFirestore.instance;
 class StoreData{

Future <String> uploadImgetoStorage(String childname,Uint8List file) async{
Reference ref=  storage.ref().child(childname);
UploadTask uploadTask=ref.putData(file);
TaskSnapshot snapshot=await uploadTask;
String downloadUrl=   await snapshot.ref.getDownloadURL();
return downloadUrl;
}

Future <String> SaveData({required  Uint8List file}) async{
String resp="Some Error Occured";
try {
 
 String imageUrl=await uploadImgetoStorage("ProfileImage",file);
 
 resp="Succes";
} catch (e) {
  resp=e.toString();
}
return resp;


}

 }

//  Widget builderUsersListitem(Map<String,dynamic> userdata,BuildContext context){

// if(userdata["email"]!=auth_service.getCurrentUser()!.email){
//   return UserTile(onTap: () {
//   Navigator.push(context, MaterialPageRoute(builder: (context)=> chat_Page(reciever_email: userdata["email"],recieverID:userdata['uid'],)));
// },

// text: userdata["email"],

// imag: userdata['imagelink'],



// );

// }
// else{
//   return Container();
// }

// }   this is code and this is the eception