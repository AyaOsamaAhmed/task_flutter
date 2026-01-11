import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task_flutter/custom_buttom.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image(image: AssetImage('assets/images/splash.jpg')),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end  ,
              children: [
                SizedBox(height: 200),

                CustomButtom(name: 'Login', textColor: Colors.white , backgroundColor: Colors.black , onPressed: (){},),
                SizedBox(height: 20),
                CustomButtom(name: 'Registration' , textColor: Colors.black , backgroundColor: Colors.white , onPressed: (){},),
               SizedBox(height: 40),
                Text('Continue as a guest', style: TextStyle(color: Colors.green, fontSize: 16, decoration: TextDecoration.underline,),
                )

              ]
            ),
          ),

        ],
      ),
    );
  }
}
