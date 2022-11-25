import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../view_model/login_view_model/login_cubit.dart';
import '../../view_model/login_view_model/login_states.dart';
import 'components/login_button.dart';
import 'components/login_form.dart';
import 'components/login_logo.dart';
import 'components/login_register_row.dart';
import 'components/login_title.dart';
import 'package:onboarding/shared/components/error_snackbar.dart';
import 'package:onboarding/shared/components/loading_screen.dart';


class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context)=>  LoginCubit(),
      child: BlocConsumer<LoginCubit,LoginStates>(
        listener: (context,state) {
          if (state is AuthErrorState) {
            ShowErrorMessage(state.error.toString());
          }
        },
        builder: (context,state) {
          LoginCubit cubit = LoginCubit.get(context);
          if(state is! AuthLoadingState) {
            return Scaffold(
              body: Padding(
                padding: const EdgeInsets.fromLTRB(20,20,20,0),
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const LoginLogo(),
                        const LoginTitle(),
                        LoginForm(cubit),
                        LoginButton(cubit : cubit, loginContext: context,),
                        const LoginRegisterRow()
                      ],
                    ),
                  ),
                ),
              ),
            );
          }
          else {
            return const LoadingScreen();
          }
        }
      ),
    );

  }

}

