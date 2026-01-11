import 'package:flutter/material.dart';

class CustomTextForm extends StatelessWidget{
  final bool isObsecure;
  final String lableText ;
  final TextInputType keyboardType ;
  final IconButton? suffixIcon ;
  final String? Function(String?)? validator ;
  final void Function(String?)? onSaved;

   CustomTextForm({
    this.isObsecure = false,
    required this.lableText ,
    this.validator,
   this.onSaved,
     required this.keyboardType, this.suffixIcon});


  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isObsecure,
      keyboardType: keyboardType ,
      decoration: InputDecoration(
          labelText: lableText,
          border: OutlineInputBorder(),
        suffixIcon: suffixIcon,
      ),
      validator: validator,
      onSaved: onSaved,
    );
  }

}
