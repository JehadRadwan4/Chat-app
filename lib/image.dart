import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
pickImage(ImageSource source) async{
final ImagePicker imagePicker=ImagePicker();
XFile? file=await imagePicker.pickImage(source: source);
if(file!= null){
  return 

  await file.readAsBytes();
 
}
print("No image selected");
}



Future <void> uploadImgetoFirebase(File image) async{
  final ImagePicker imagePicker=ImagePicker();
  String? imageUrl;
try {
  Reference reference =FirebaseStorage.instance.ref().child("images/${DateTime.now().microsecondsSinceEpoch}");
  await reference.putFile(image).whenComplete(() => null);
  imageUrl=await reference.getDownloadURL();
}

 catch (e) {
  
}
}