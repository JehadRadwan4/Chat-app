import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_chatapp/chatservices.dart';
import 'package:flutter_application_chatapp/homepage.dart';
import 'package:flutter_application_chatapp/register.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'dart:typed_data';
class ChatBubble extends StatefulWidget {
  final String? message;
  final bool iscurrent;
  final String messageId;
  final String userId;
  final String? imageUrl;

   ChatBubble({super.key,this.message,required this.iscurrent,required this.messageId, required this.userId, this.imageUrl});

  @override
  State<ChatBubble> createState() => _ChatBubbleState();

  
}



class _ChatBubbleState extends State<ChatBubble> {

   Uint8List? _imageBytes;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadImage();
  }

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

  
void showoption(BuildContext context,String messageId, userId){
  showModalBottomSheet(context: context, builder: (context){
    return SafeArea(child: Wrap(children: [
      //report button
      ListTile(
        leading: Icon(Icons.flag),
        title: Text('Report'),
        onTap: () {
          Navigator.pop(context);
          reportContent(context,messageId,userId);
        },
      ),
      ListTile(
        leading: Icon(Icons.block),
        title: Text('Block'),
        onTap: () {
           Navigator.pop(context);
          Blockuser(context,userId);
        },
      ),
      ListTile(
        leading: Icon(Icons.cancel),
        title: Text('Cancel'),
        onTap: () {
           Navigator.pop(context);
          
        },
      )
    ],));
  });
}

void reportContent(BuildContext context,String message,String  userId){
showDialog(context: context, builder: (context)=>AlertDialog(
  title: Text("Report Message"),
  content: Text("Are you sure you want to report this meesage?"),
  actions: [TextButton(onPressed: (){  Navigator.pop(context);}, child:Text("Cancel") ),
            TextButton(onPressed: (){  
             Chat_services().ReportUser(widget.messageId, userId);

              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Message Reported")));
              }, child:Text("Report"), )],
) );
}

void Blockuser(BuildContext context,String userId){
showDialog(context: context, builder: (context)=>AlertDialog(
  title: Text("Block User"),
  content: Text("Are you sure you want to Block this User?"),
  actions: [TextButton(onPressed: (){  Navigator.pop(context);}, child:Text("Cancel") ),
            TextButton(onPressed: (){  
             Chat_services().BlocktUser( userId);

              Navigator.pop(context);
               Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("User Blocked")));
              }, child:Text("Block"), )],
) );
}

//   @override
 
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onLongPress: () {
//         if(!widget.iscurrent){
//           showoption(context, widget.messageId, widget.userId);
//         }
//       },
//       child: widget.message!=null?
      
//       Container(
//             child: Text(widget.message!,style: TextStyle(color: Colors.white),),
//             decoration: BoxDecoration( borderRadius:widget.iscurrent? BorderRadius.only(topLeft: Radius.circular(30),bottomLeft: Radius.circular(30),bottomRight: Radius.circular(30)):BorderRadius.only(topRight: Radius.circular(30),bottomLeft: Radius.circular(30),bottomRight: Radius.circular(30))
//             ,color: widget.iscurrent?Colors.cyan:Color.fromARGB(255, 159, 204, 240)),
//             padding: EdgeInsets.all(16),
//             margin: EdgeInsets.symmetric(vertical: 2.5,horizontal: 25),
           
//        )
//        :Container(child: Image.memory(_imageBytes!),)
//     );






    
//   }
// }

@override
Widget build(BuildContext context) {
  return GestureDetector(
    onLongPress: () {
      if (!widget.iscurrent) {
        showoption(context, widget.messageId, widget.userId);
      }
    },
    child: Column(
      crossAxisAlignment: widget.iscurrent ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        if (widget.message != null && widget.message!.isNotEmpty)
          Container(
            child: Text(
              widget.message!,
              style: TextStyle(color: Colors.white),
            ),
            decoration: BoxDecoration(
              borderRadius: widget.iscurrent
                  ? BorderRadius.only(
                      topLeft: Radius.circular(30),
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    )
                  : BorderRadius.only(
                      topRight: Radius.circular(30),
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
              color: widget.iscurrent ? Color.fromARGB(255, 159, 204, 240) : Color.fromARGB(255, 159, 204, 240),
            ),
            padding: EdgeInsets.all(16),
            margin: EdgeInsets.symmetric(vertical: 2.5, horizontal: 25),
          ),
        if (_imageBytes != null)
          Container(width: 400,height: 400,
            child: Image.memory(_imageBytes!,fit: BoxFit.cover,),
            decoration: BoxDecoration(
              borderRadius: widget.iscurrent
                  ? BorderRadius.only(
                      topLeft: Radius.circular(30),
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    )
                  : BorderRadius.only(
                      topRight: Radius.circular(30),
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
              color: widget.iscurrent ? Color.fromARGB(255, 159, 204, 240) : Color.fromARGB(255, 159, 204, 240),
            ),
            padding: EdgeInsets.all(16),
            margin: EdgeInsets.symmetric(vertical: 2.5, horizontal: 25),
          ),
        if (_imageBytes == null && widget.imageUrl != null && _isLoading)
          CircularProgressIndicator(), // Optionally show a loading indicator while the image is being fetched.
      ],
    ),
  );
}
}