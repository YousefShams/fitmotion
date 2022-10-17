import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: const Center(
          child : Text("Signup Screen", textAlign: TextAlign.center,)
        )
      ),
    );

  }

}