import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:great_oak/src/widget/custom_input_field_widget.dart';
import 'package:great_oak/src/widget/custom_text_widget.dart';

class Auth extends StatefulWidget {
  const Auth({super.key});

  @override
  State<Auth> createState() => _AuthState();
}

class _AuthState extends State<Auth> {

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          CustomInputFieldWidget(
              controller: emailController,
              hintText: "Enter Email",
          ),
          CustomInputFieldWidget(
            controller: passwordController,
            hintText: "Enter password",
          ),
          ElevatedButton(
              onPressed: (){
                firebaseAuth.createUserWithEmailAndPassword(
                    email: emailController.text.toString(),
                    password: passwordController.text.toString()
                ).then((error){
                  print("User Create Successfull");
                });

              },
              child: CustomTextWidget(text: "Login")
          ),
        ],
      ),
    );
  }
}
