import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task_flutter/custom_icon_buttom.dart';
import 'package:task_flutter/custom_text_form.dart';

import 'custom_buttom.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              SizedBox(height: 20,),
              Image(image: AssetImage('assets/images/back.png'),width: 30 , height: 30,),
              SizedBox(height: 40,),
              Text('Welcome back! Glad to see you, Again!' , style: TextStyle(fontSize: 28 , fontWeight: FontWeight.bold),),

              SizedBox(height: 40,),
              Form(child: Column(
                children: [
                  CustomTextForm(lableText: 'enter your email',keyboardType: TextInputType.emailAddress, ),
                  SizedBox(height: 20,),
                  CustomTextForm(lableText: 'enter your password', isObsecure: true , keyboardType: TextInputType.number,
                    suffixIcon: IconButton(
                      icon: Icon(Icons.visibility), onPressed: () {  },
                      ),
                    ),
                ],
              )),

              SizedBox(height: 20,),
              Container(
                  width: double.maxFinite,
                  child: Text('Forget Password?' ,textAlign: TextAlign.end,style: TextStyle(fontSize: 16 ),)
              ),

              SizedBox(height: 20,),
              CustomButtom(name: 'Login', textColor: Colors.white , backgroundColor: Colors.black , onPressed: (){},),

              SizedBox(height: 20,),
              Container(
              width: double.maxFinite,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(width: 100, child: Divider(thickness: 1),),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15.0),
                      child: Text('Or Login With' ,textAlign: TextAlign.end,style: TextStyle(fontSize: 16 ),),
                    ),
                    SizedBox(width: 100, child: Divider(thickness: 1),),

                  ])),

              SizedBox(height: 20,),
              Container(
                width: double.maxFinite,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    CustomIconButtom(name: 'assets/images/facebook.png'),
                    CustomIconButtom(name: 'assets/images/google.png'),
                    CustomIconButtom(name: 'assets/images/apple.png')
                  ],
                ),
              ),
              Spacer(),
          Container(
            width: double.maxFinite,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
                children: [
              Text('Don\'t have an account ? ', style: TextStyle(color: Colors.black, fontSize: 16),),
              Text('Register Now ', style: TextStyle(color: Colors.lightGreen, fontSize: 16),),
          ]))

            ]
          ),
        ),
      ),
    );
  }
}
