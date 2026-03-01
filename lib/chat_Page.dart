

import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_chatapp/auth_services.dart';
import 'package:flutter_application_chatapp/chatbubble.dart';
import 'package:flutter_application_chatapp/chatservices.dart';
import 'package:flutter_application_chatapp/homepage.dart';
import 'package:flutter_application_chatapp/messaging.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
 Uint8List? _imageBytes;


class chat_Page extends StatefulWidget {
  final String reciever_email;
  final String recieverID;
  final String? imageUrl;
  final String nickname;
  
 chat_Page({super.key,required this.reciever_email,required this.recieverID,required this.imageUrl,required this.nickname});

  @override
  State<chat_Page> createState() => _chat_PageState();
}


class _chat_PageState extends State<chat_Page> {
 XFile? image;
  UploadTask? uploadTask;

void saveProfile() async{
 final ref=FirebaseStorage.instance.ref().child("ProfileImage/${image?.name}");
    uploadTask=  ref.putFile(File(image!.path));
    final snapshot=await uploadTask!.whenComplete(() => null);
    final downloadUrl=await snapshot.ref.getDownloadURL();
}
 

  void selectimage() async{
final pic=await ImagePicker().pickImage(source: ImageSource.gallery);
    
           if(pic!=null){
          
           setState(() {
               image=pic;
           });
       }
         saveProfile();
       sendmessagesimages();
      
}

  //chat and auth services
  final Chat_services chat_service=Chat_services();

  final auth_services  auth_service =auth_services();

  final TextEditingController messagecontroller =TextEditingController();



//for text field focus
FocusNode myfocusnode=FocusNode();

@override
  void initState() {
    // TODO: implement initState
    super.initState();
    
    myfocusnode.addListener(() {
      if(myfocusnode.hasFocus){
        print ("kjk");
        Future.delayed(Duration(milliseconds: 500),(){
          scrollDown();
        });
      }else{
        print("hghg");
      }
    });
    Future.delayed(Duration(milliseconds: 500),(){
          scrollDown();
        });
         _loadImage();
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    myfocusnode.dispose();
    messagecontroller.dispose();
  }

  //scroll controller
  final ScrollController scrollController=ScrollController();

  void scrollDown(){
    scrollController.animateTo(scrollController.position.maxScrollExtent, duration: Duration(seconds: 1), curve: Curves.fastOutSlowIn);
  }
  //send messages
  void sendmessages () async {
      // if there is something inside the textfield 
      if(messagecontroller.text.isNotEmpty){
        //send the messages
        await chat_service.sendmessages(widget.recieverID, messagecontroller.text);
        
        
        
        FirebaseApi d=FirebaseApi();
        
      //clear text controller
      messagecontroller.clear();
      }
      

      
      scrollDown();
  }

  void sendmessagesimages () async {
      // if there is something inside the textfield 
      
        await chat_service.sendmessagesimages(widget.recieverID, image!);
        
        
        
        FirebaseApi d=FirebaseApi();
        
     
      
      

      
      scrollDown();
  }

  bool _isLoading = true;

 
Future<void> _loadImage() async {
    if (widget.imageUrl != null && widget.imageUrl!.isNotEmpty) {
      try {
        final response = await http.get(Uri.parse('${widget.imageUrl}?t=${DateTime.now().millisecondsSinceEpoch}'));
        if (response.statusCode == 200) {
          setState(() {
            _imageBytes = response.bodyBytes;
            _isLoading = false;
          });
        } else {
          setState(() {
            _isLoading = false;
          });
        }
      } catch (e) {
        print('Error downloading image: $e');
        setState(() {
          _isLoading = false;
        });
      }
    } else {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
  

      body:Column(children: [
        SizedBox(height: 20,),
         Container(height: 100,color:const Color.fromARGB(255, 159, 204, 240)  ,child: 
         Row(children: [
          IconButton(onPressed: (){}, icon: Icon(Icons.arrow_circle_left_outlined)),
         
          CircleAvatar(
                    radius: 25,
                    backgroundImage: _imageBytes != null ? MemoryImage(_imageBytes!) : null,
                    backgroundColor: _imageBytes == null ? Colors.cyan : null,
                    child: _imageBytes == null ? Icon(Icons.person) : null,
                  ),
                  SizedBox(width: 20,),
                  Text(widget.nickname,style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold),),
                  SizedBox(width: 170,),
                 IconButton(onPressed: (){}, icon: Icon(Icons.more_vert)) ],),),
        Expanded(child: buildmessagelist()),
        //user input
        buildmessageinput()
      ],),
        
    );
  }

  Widget buildmessagelist(){
  String sender_ID=auth_service.getCurrentUser()!.uid;
  return StreamBuilder(
    stream: chat_service.getmessages(widget.recieverID, sender_ID),
    builder: (context,snapshot){
       //error
    if(snapshot.hasError){
      return Text("Error");
    }

    //looding
    if(snapshot.connectionState==ConnectionState.waiting){
      return Text("Looding...");
    }

    //return list view

    return ListView(
      controller: scrollController,
      children: 
      snapshot.data!.docs.map((doc)=>buildmessageItem(doc)).toList()
    );
    });
}

Widget buildmessageItem(DocumentSnapshot doc) {
  Map<String,dynamic> data=doc.data() as Map<String,dynamic>;

  //is  current user
  bool iscurrentuser=data['senderID']==auth_service.getCurrentUser()!.uid;

  //align message to the rith pos
  var alignment = iscurrentuser?Alignment.centerRight:Alignment.centerLeft;
  
  

  return Container(alignment: alignment,child: Column(
   
    crossAxisAlignment: iscurrentuser? CrossAxisAlignment.end:CrossAxisAlignment.start,
    children: [
      
      ChatBubble(message: data['message'], iscurrent: iscurrentuser,messageId: doc.id,userId: data['senderID'],imageUrl: data['image'],)
    ],
  ));
  


}

//biuld message input
Widget buildmessageinput(){
  return Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: Row(children: [
      SizedBox(width: 7,),
      Expanded(child: Container(
        margin: EdgeInsets.symmetric(horizontal: 5,vertical: 8),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: const Color.fromARGB(255, 159, 204, 240)),
        child: TextFormField(
           
          focusNode: myfocusnode,
          controller: messagecontroller,
                                   decoration: InputDecoration(hintText: "  Type a message...",border: InputBorder.none,
                                                              suffixIcon: IconButton(onPressed: (){selectimage();}, icon: Icon(Icons.photo,color:Colors.white,))),   ),
      
      ))
      
    ,Container(margin: EdgeInsets.only(right: 18),decoration: BoxDecoration(color: Color.fromARGB(255, 159, 204, 240),shape: BoxShape.circle),child: IconButton(onPressed: sendmessages, icon: Icon(Icons.send,color: Colors.white,))),
    
    ]
    
    ,),
  );
}
}

