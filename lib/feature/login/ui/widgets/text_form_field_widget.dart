import 'package:material_ui/material_ui.dart';


class TextFormFieldWidget extends StatelessWidget {
  final String hint;
  final IconData? suffIcon;
  const new({super.key, required this.hint, this.suffIcon});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: .emailAddress,
      cursorColor: Colors.brown,
      decoration: InputDecoration(
        fillColor: Colors.white,
        filled: true,
        suffixIcon: Icon(suffIcon, color: Colors.grey,),
        hint: Text(hint,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight(400),
          color: Colors.grey
        ),),
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(30)
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(30)
        )
      ),
    );
  }
}