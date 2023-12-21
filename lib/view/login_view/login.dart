import 'package:fitmotion/data/local/local_api.dart';
import 'package:fitmotion/data/network/remote_api.dart';
import 'package:fitmotion/repository/user_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../view_model/login_view_model/login_cubit.dart';
import '../../view_model/login_view_model/login_states.dart';
import 'components/login_button.dart';
import 'components/login_form.dart';
import 'components/login_logo.dart';
import 'components/login_register_row.dart';
import 'components/login_title.dart';
import 'package:fitmotion/shared/components/loading_screen.dart';


class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => LoginCubit(UserRepository(LocalApi(), RemoteApi())),
      child: BlocBuilder<LoginCubit,LoginStates>(
        builder: (context,state) {
          LoginCubit cubit = LoginCubit.get(context);
          return Visibility(
            visible: state is! AuthLoadingState,
            replacement: const LoadingScreen(),
            child: Scaffold(
              body: Padding(
                padding: const EdgeInsets.fromLTRB(20,10,20,0),
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        LoginLogo(cubit),
                        const LoginTitle(),
                        LoginForm(cubit.formKey, emailController: cubit.emailController,
                          passController: cubit.passwordController),
                        LoginButton(cubit : cubit, loginContext: context,),
                        const LoginRegisterRow()
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        }
      ),
    );

  }

}

