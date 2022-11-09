import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import '../controller/cubit.dart';
import '../controller/states.dart';
import '../../shared/components/app_components.dart';

class LoginScreen extends StatelessWidget {


  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return BlocProvider(
      create: (BuildContext context)=>  LoginCubit(),
      child: BlocConsumer<LoginCubit,LoginStates>(
        listener: (context,state) {},
        builder: (context,state) {
          LoginCubit cubit = LoginCubit.get(context);
          return Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Lottie.asset('assets/images/login.json'),
                      Center(
                        child: Text(
                          'Login',
                          style: AppStyles.signupTitleStyle(),
                        ),
                      ),
                      const SizedBox(
                        height: 40.0,
                      ),
                      Form(
                        key: cubit.formKey,
                        child: Column(
                          children: [
                            AppComponents.DefaultTextField(
                                keyboardType: TextInputType.emailAddress,
                                placeholder: "Email",
                                icon: Icons.email,
                                controller: cubit.emailController ,
                                pattern: RegExp("\w+"),
                                errorMessage: "Email Cannot be Empty",
                                autoValidate: false
                            ),
                            const SizedBox(
                              height: 15.0,
                            ),
                            AppComponents.DefaultTextField(
                                keyboardType: TextInputType.visiblePassword, //text?
                                placeholder: "Password",
                                icon: Icons.password,
                                controller: cubit.passwordController,
                                pattern: RegExp("\w+"),
                                obscure: true,
                                errorMessage: "Password Cannot be Empty",
                                autoValidate: false
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      // Row(
                      //   children: [
                      //     Checkbox(
                      //         activeColor: AppStyles.primaryColorDarker,
                      //         value: cubit.value,
                      //         onChanged: (value){
                      //           cubit.rememberMeButtonIsTrue();
                      //
                      //         }),
                      //     const Text(
                      //       'Remember Me',
                      //       style: TextStyle(
                      //         fontSize: 15,
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      const SizedBox(
                        height: 30.0,
                      ),
                      AppComponents.DefaultButton(text: "Login",
                          onPressed: ()
                          {
                            cubit.LoginSubmitEvent();

                          },
                          size: 25),
                      const SizedBox(
                        height: 20.0,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Don\'t have an account?',
                          ),
                          TextButton(
                            onPressed: () {
                              // TODO: Navigate to Signup Page
                              Navigator.pushNamed(context, "/signup");
                            },
                            child: const Text(
                              'Register Now',
                              style: TextStyle(color: AppStyles.primaryColorDarker),
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),

                        ],
                      ),
                      (cubit.errorMessage != null) ?
                      Text('${cubit.errorMessage}',
                        style: const TextStyle(color: Colors.red,
                          fontSize: 15.0,
                        ),
                      ) : const SizedBox(),
                      //some widget :
                    ],
                  ),
                ),
              ),
            ),
          );
        } ,
      ),
    );

  }

}

//GAMEDDD!