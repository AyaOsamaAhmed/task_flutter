import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomButtom extends StatelessWidget {
  final String name ;
  final Color textColor;
  final Color backgroundColor;
  final void Function()? onPressed ;
  const CustomButtom({super.key,
    required this.name,
    this.onPressed,
    required this.textColor,
    required this.backgroundColor});


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Text(name ,
          style: TextStyle(color: textColor , fontSize: 16),
        ),
        style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(10) // if it is not allow , delete border
        )
        ),
      ),
    );
  }
}
