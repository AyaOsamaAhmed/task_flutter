import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomIconButtom extends StatelessWidget {
  final String name ;
  final void Function()? onPressed ;
  const CustomIconButtom({super.key,
    required this.name,
    this.onPressed,});


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 80,
      child: IconButton(
        padding: EdgeInsets.all(20.0),
        icon: Image.asset(name) ,
        onPressed: onPressed,
        style: IconButton.styleFrom(
            side: BorderSide(color: Colors.grey , width: 2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(10) // if it is not allow , delete border
        )
        ),
      ),
    );
  }
}
