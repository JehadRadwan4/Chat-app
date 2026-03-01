
import 'dart:io';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_chatapp/message.dart';
import 'package:flutter_application_chatapp/register.dart';
import 'package:image_picker/image_picker.dart';

class Chat_services extends ChangeNotifier{
 XFile? image;
//get instanse of firestore

final FirebaseFirestore firestore=FirebaseFirestore.instance;
final FirebaseAuth auth =FirebaseAuth.instance;
 final FirebaseStorage storage=FirebaseStorage.instance;
//get all  user stream

Stream <List<Map<String,dynamic>>> getUsersStream(){

return firestore.collection("Users").snapshots().map((snapshot){

  return snapshot.docs.map((doc) {
    //go throw each individual user
    final user=doc.data();
    return user;
  },).toList();
} );


}
//get all  user stream except blocked
Stream <List<Map<String,dynamic>>> getUsersStreamExceptBlocked(){
  final currentuser=auth.currentUser;
  return firestore.collection('Users').doc(currentuser!.uid).collection("BlockUsers").snapshots().asyncMap((snapshot)async{
    //get block user id
    final blockeduserid=snapshot.docs.map((doc) => doc.id).toList();

    //get all users
    final userSnapshot=await firestore.collection('Users').get();

    
    //return users as stream list,except current user and blocked

    return userSnapshot.docs.where((doc) => doc.data()['email'] !=currentuser.email && !blockeduserid.contains(doc.id)).map((doc) => doc.data()).toList();
  });
}

//send masseges

Future <void> sendmessages(String recieverID,message) async{
// get current user info


final  String currentuserID=auth.currentUser!.uid;
final String  currentuserEmail=auth.currentUser!.email!;
final Timestamp timestamp=Timestamp.now();


//creat a new message
Message newmessage=Message(senderID: currentuserID, senderEmail: currentuserEmail, recieverID: recieverID, message: message, timestamp: timestamp);

//construct chat room id for the the users (sorted to rnsure uniqieness)

List <String> ids=[currentuserID,recieverID];
ids.sort();
//sort the ids to ensure chatrooms is the same for 2 people 
String chatRoomId=ids.join('_');

//add new message to database
await firestore.collection('Chat_rooms').doc(chatRoomId).collection("messages").add(newmessage.toMap());






}

Future <void> sendmessagesimages(String recieverID,XFile image) async{
// get current user info


final  String currentuserID=auth.currentUser!.uid;
final String  currentuserEmail=auth.currentUser!.email!;
final Timestamp timestamp=Timestamp.now();


    final ref=FirebaseStorage.instance.ref().child("ProfileImage/${image?.name}");
     UploadTask? uploadTask;
    uploadTask=  ref.putFile(File(image!.path));
    final snapshot=await uploadTask!.whenComplete(() => null);
    final downloadUrl=await snapshot.ref.getDownloadURL();

//creat a new message
Messageimage newmessage=Messageimage(senderID: currentuserID, senderEmail: currentuserEmail, recieverID: recieverID, image: downloadUrl, timestamp: timestamp);

//construct chat room id for the the users (sorted to rnsure uniqieness)

List <String> ids=[currentuserID,recieverID];
ids.sort();
//sort the ids to ensure chatrooms is the same for 2 people 
String chatRoomId=ids.join('_');

//add new message to database
await firestore.collection('Chat_rooms').doc(chatRoomId).collection("messages").add(newmessage.toMap());






}

//get messages

Stream <QuerySnapshot> getmessages(String userid,otheruserid){
  //construct a chat room id for the 2 users
  List <String>ids =[userid,otheruserid];
  ids.sort();
  String chatRoomId=ids.join('_');
  return firestore.collection("Chat_rooms").doc(chatRoomId).collection("messages").orderBy("timestamp",descending: false).snapshots();
}

//

//Report users
Future <void>ReportUser(String messageID, String userID) async{
final currentUser=auth.currentUser;
final report={
  'reportedBy':currentUser!.uid,
  'messageId':messageID,
  'messageOwnerId':userID,
  'timestamp':FieldValue.serverTimestamp(),
};
await firestore.collection("Reports").add(report);
}

//Block User

Future <void>BlocktUser(String userID) async{
final currentUser=auth.currentUser;
await firestore.collection("Users").doc(currentUser!.uid).collection('BlockUsers').doc(userID).set({
  
});
notifyListeners();
}

//UnBlock Users

Future <void>unBlocktUser(String BlockedUserid) async{
final currentUser=auth.currentUser;
await firestore.collection("Users").doc(currentUser!.uid).collection('BlockUsers').doc(BlockedUserid).delete();

}
//Get Blocked Users Stream
Stream <List<Map<String,dynamic>>> GetBlockedUsersStream(String userid){
  return firestore.collection('Users').doc(userid).collection('BlockUsers').snapshots().asyncMap((snapshot) async{
    //get list of blocked user id
    final blockuserid=snapshot.docs.map((doc) => doc.id).toList();
    final userDocs=await Future.wait(
      blockuserid.map((id) => firestore.collection('Users').doc(id).get())
    );
    //return a list
    return userDocs.map((doc) => doc.data() as Map<String,dynamic>).toList();
  });
}
}

