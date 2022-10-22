import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import '../controller/cubit.dart';
import '../controller/states.dart';
import '../../shared/components/app_components.dart';

class LoginScreen extends StatelessWidget {


  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    return BlocProvider(
      create: (BuildContext context)=>  ButtonCubit(),


    child: BlocConsumer<ButtonCubit,ButtonStates>(
    listener: (context,state)
    {

    },
      builder: (context,state)
      {
        return Scaffold(

          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Center(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Lottie.network(
                      'https://assets10.lottiefiles.com/packages/lf20_fbpbl0qw.json',
                      width: 300,
                      height: 300,
                    ),
                    const Center(
                      child: Text(
                        'Login',
                        style: TextStyle(
                          fontSize: 40.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 40.0,
                    ),
                    TextFormField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,

                      onFieldSubmitted: (String value) {
                        print(value);
                      },
                      onChanged: (String value) {
                        print(value);
                      },
                      decoration: InputDecoration(
                        labelText: 'Enter your email',
                        prefixIcon: const Icon(
                          Icons.email,
                        ),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),

                      ),

                    ),
                    const SizedBox(
                      height: 15.0,
                    ),
                    TextFormField(

                      controller: passwordController,
                      keyboardType: TextInputType.visiblePassword,

                      obscureText: true,
                      onFieldSubmitted: (String value) {
                        print(value);
                      },
                      onChanged: (String value) {
                        print(value);
                      },
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: const Icon(
                          Icons.lock,
                        ),
                        suffixIcon: const Icon(
                          Icons.remove_red_eye,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30.0),
                        ),

                      ),

                    ),
                   const SizedBox(
                     height: 5,
                   ),
                    Row(
                      children: [
                        Checkbox(
                            value: ButtonCubit.get(context).value,
                            onChanged: (value){
                              ButtonCubit.get(context).rememberMeButtonIsTrue();
                            }),
                       const Text('Remember Me',
                       style: TextStyle(
                         fontSize: 15,
                       ),
                       ),
                      ],
                    ),
                    const SizedBox(
                      height: 20.0,
                    ),
                    AppComponents.defaultButton(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30.0),
                          color: Colors.green,
                          boxShadow: const [
                            BoxShadow(
                              offset: Offset(0.0,2.0),
                              blurRadius: 2.0,
                              color: Colors.grey,
                            ),
                          ],

                        ),
                      text: 'Login',

                      width: 250,
                      height: 60,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                      function: ()
                      {

                      }

                    ),
                    const SizedBox(
                      height: 20.0,
                    ),
                    AppComponents.defaultButton(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30.0),
                        color: Colors.white,
                          boxShadow: const [
                                  BoxShadow(
                                    offset: Offset(0.0,2.0),
                                    blurRadius: 2.0,
                                     color: Colors.lightGreenAccent,
                                   ),
                                 ],

                      ),
                        text: 'Sign in with Google ',
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                        ),

                        width: 250,
                        height: 60,
                        function: ()
                        {

                        }

                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Don\'t have an account?',
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text(
                            'Register Now',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    ),
    );

  }

}