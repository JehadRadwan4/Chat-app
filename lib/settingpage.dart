import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_chatapp/Blockeduserpage.dart';

class Settingpage extends StatelessWidget {
  const Settingpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    appBar:  AppBar(title: Text("Settings"),backgroundColor: Colors.transparent,foregroundColor: Colors.grey,elevation: 0,
   ),
   
   body: Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
                    margin: EdgeInsets.only(left: 25,top: 10,right: 25),
                    padding: EdgeInsets.only(left: 25,right: 25,top: 20,bottom: 20),





          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text("Blocked Users",style: TextStyle(fontWeight: FontWeight.bold),),
                       IconButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>Blockeduserpage()));}, icon: Icon(Icons.arrow_forward_rounded))],),
   )
   
   
   
   
   
   
   
   
   );
  }
}