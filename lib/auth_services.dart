import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_chatapp/Uploadimage.dart';
import 'dart:io';

import 'package:image_picker/image_picker.dart';
class auth_services{
  final FirebaseAuth auth=FirebaseAuth.instance;
  final FirebaseFirestore firestore=FirebaseFirestore.instance;
   final FirebaseStorage storage=FirebaseStorage.instance;
  //get current user
  User?getCurrentUser(){
    return auth.currentUser;
  }
  //sign in 
  Future<UserCredential> signInWithEmailAndPassword(String email,String password)async{
    try{
    UserCredential userCredential=await auth.signInWithEmailAndPassword(email: email, password: password);
     
     
     //save user info in a separwte doc
     firestore.collection("Users").doc(userCredential.user!.uid).set({
      'uid':userCredential.user!.uid,
      'email':email,
     });
    
    firestore.collection("Users").add({
            'email':email,
            'pass':password,
            
          });

     return userCredential;
  }
  on FirebaseAuthException catch(e){
    throw Exception(e.code);

  }
  }

  //sign out
  Future <void> signout()async{
    return await auth.signOut();
  }
  //sign up
  Future<UserCredential> signUnWithEmailAndPassword(String email,String password,XFile image,String nickname)async{
    try{
    UserCredential userCredential=await auth.createUserWithEmailAndPassword(email: email, password: password);
     

    final ref=FirebaseStorage.instance.ref().child("ProfileImage/${image?.name}");
     UploadTask? uploadTask;
    uploadTask=  ref.putFile(File(image!.path));
    final snapshot=await uploadTask!.whenComplete(() => null);
    final downloadUrl=await snapshot.ref.getDownloadURL();

     
     //save user info in a separwte doc
     firestore.collection("Users").doc(userCredential.user!.uid).set({
      'uid':userCredential.user!.uid,
      'email':email,
      'imagelink':downloadUrl,
      'nickname':nickname
     });
    
    
    
     return userCredential;
  }
  on FirebaseAuthException catch(e){
    throw Exception(e.code);

  
  }}
}