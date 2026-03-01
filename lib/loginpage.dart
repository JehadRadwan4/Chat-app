import 'package:flutter/material.dart';
import 'package:flutter_application_chatapp/auth_services.dart';
import 'package:flutter_application_chatapp/register.dart';




class loginpage extends StatelessWidget {

  final  void Function ()?onTap;
 late String Email;
late String Password;

 
void login(BuildContext context) async{
  final auth_service=auth_services();
  try {
    await auth_service.signInWithEmailAndPassword(Email, Password);
    
  } catch (e) {
    showDialog(context: context, builder: (context)=>AlertDialog(title: Text(e.toString()),));
  }
}


 loginpage({super.key,this.onTap});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(mainAxisAlignment: MainAxisAlignment.center,
        children: [
        
        Icon(Icons.message,
        size: 60,
        color: Colors.cyanAccent,),
        SizedBox(height: 25,),
        Text("Welcome back, you've been missed!"),

        SizedBox(height: 25,),

        TextFormField(
          onChanged: (value) {
            Email=value;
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
           Password=value;
          },
          
          obscureText: true,
          decoration: InputDecoration(enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.black)

        ),
        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.black)),
        fillColor:Colors.cyanAccent,
        filled: true,
        hintText: "Password"
        ),),


        SizedBox(height: 25,),

        MaterialButton(onPressed: (){login(context);},child: Text("login"),),

        SizedBox(height: 10,),
        Row(children: [
          Text("Not a member?"),
          GestureDetector(onTap: onTap,child:Text("Register Now!",style: TextStyle(fontWeight: FontWeight.bold),), ),
        ],)



      ],),
    );
  }
}