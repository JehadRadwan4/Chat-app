// import 'package:flutter/material.dart';
// import 'dart:typed_data';
// class UserTile extends StatelessWidget {
// final  String text;
// final Uint8List ? imag;
// final void Function()? onTap;
//   const UserTile({super.key,required this.onTap,required this.text,this.imag});

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(

//     onTap: onTap,
//     child: Container(
//       decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
//       margin: EdgeInsets.symmetric(vertical: 5,horizontal: 25),
//       padding: EdgeInsets.all(20),
//       child: Row(children: [
//          imag!=null?
//         CircleAvatar(radius: 20,backgroundImage: MemoryImage(imag!),)
//         :
//         CircleAvatar(radius: 20,backgroundColor: Colors.cyan,child: IconButton(onPressed: (){}, icon: Icon(Icons.person)),),
        
        
        
//                             SizedBox(width: 20,),
//                             Text(text)
      
      
      
//       ],),
//     ),

//     );
//   }
// }


import 'package:flutter/material.dart';
import 'dart:typed_data';
import 'package:http/http.dart' as http;

class UserTile extends StatefulWidget {
  final String text;
  final String? imageUrl;
  final void Function()? onTap;

  const UserTile({
    super.key,
    required this.onTap,
    required this.text,
    this.imageUrl,
  });

  @override
  _UserTileState createState() => _UserTileState();
}

class _UserTileState extends State<UserTile> {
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

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        margin: EdgeInsets.symmetric(vertical: 5, horizontal: 25),
        padding: EdgeInsets.all(20),
        child: Row(
          children: [
            _isLoading
                ? CircularProgressIndicator()
                : CircleAvatar(
                    radius: 20,
                    backgroundImage: _imageBytes != null ? MemoryImage(_imageBytes!) : null,
                    backgroundColor: _imageBytes == null ? Colors.cyan : null,
                    child: _imageBytes == null ? Icon(Icons.person) : null,
                  ),
            SizedBox(width: 20),
            Text(widget.text),
          ],
        ),
      ),
    );
  }
}
