// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/data/local/local_api.dart';
import 'package:onboarding/shared/components/loading_screen.dart';
import 'package:onboarding/shared/routes/app_routes.dart';
import 'package:onboarding/shared/services/utils.dart';
import 'package:onboarding/view_model/profile_view_model/profile_cubit.dart';
import 'package:onboarding/view_model/profile_view_model/profile_states.dart';
import '../../../../data/network/remote_api.dart';
import '../../../../repository/user_repository.dart';
import '../../../../shared/components/app_bar.dart';
import '../../../../shared/components/default_button_2.dart';
import '../../../../shared/components/default_form_field.dart';
import 'edit_profile_image.dart';


class EditProfilePage extends StatelessWidget {
  const EditProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (BuildContext context)=>ProfileCubit(UserRepository(LocalApi(), RemoteApi()))..getUser(),
      child:  BlocConsumer<ProfileCubit,ProfileStates>(
        listener:(context, state){} ,
        builder: (context, state){
          ProfileCubit cubit =ProfileCubit.get(context);//call object from bloc
          if(state is ProfileLoadingState)
          {
            return const LoadingScreen();
          }
          else
          {
            return WillPopScope(
              onWillPop: () async {Navigator.pushReplacementNamed(context, AppRoutes.mainRoute); return true;},
              child: Scaffold(
                appBar: FitkitAppBarWithBack(context, backRoute: AppRoutes.mainRoute),
                body: SafeArea(
                    child: ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      physics: const BouncingScrollPhysics(),
                      children: [
                        const SizedBox(height: 50,),
                        EditProfileImage(imgUrl: cubit.imgUrl,
                          onPressedCamera: () { cubit.pickImage(false); },
                          onPressedGallery: () { cubit.pickImage(true); },
                          imgPickedFile: cubit.pickedImageFile,
                          onDelete: () {  },),
                        const SizedBox(height: 24,),
                        defaultFormField(
                          controller: cubit.controller,
                          type: TextInputType.text, label: 'Full Name', prefix: Icons.person,
                        ),
                        const SizedBox(height: 75,),
                      ],
                    )
                ),
                bottomNavigationBar: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                  child: DefaultButton2(
                    onPressed: () async {
                      await cubit.onSave().timeout(const Duration(seconds: 15),
                          onTimeout: (){Utils.showToastMessage("Check your connection");});
                      Navigator.pushReplacementNamed(context, AppRoutes.mainRoute);
                    },
                    text: 'Save',
                    size: 20,
                  ),
                ),
              ),
            );
          }

        },
      ),
    );


  }
}
