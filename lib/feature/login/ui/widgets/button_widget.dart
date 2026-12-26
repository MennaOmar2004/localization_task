import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class ButtonWidget extends StatelessWidget {
  final String text;
  final Color containerColor;
  final Color textColor;
  final String? image;
  final Color? borderColor;

  const new({super.key, required this.text, required this.containerColor, required this.textColor, this.image, this.borderColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 10,),
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(30),
        border: borderColor!=null? Border.all(
          color: borderColor!):null
      ),
      child: Row(
        mainAxisAlignment: .center,
        children: [
          if(image!=null)...[
            
            Image.asset(image!,width: 30,),
      
            SizedBox(width: 10,)
      
          ],
          
          Text(text,
          style: TextStyle(
            color: textColor,
            fontSize: 18,
            fontWeight: .w400
          ),),
        ],
      ),
    );
  }
}