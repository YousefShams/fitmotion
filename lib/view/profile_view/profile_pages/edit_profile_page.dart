import 'package:flutter/material.dart';
import '../../../shared/components/app_bar.dart';
import '../../../shared/components/default_button_2.dart';
import '../../../shared/components/default_form_field.dart';
import '../edit_profile_image.dart';


class EditProfilePage extends StatelessWidget {
  const EditProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FitkitAppBarWithBack(context),
      body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              physics: const BouncingScrollPhysics(),
              children: [
                const SizedBox(height: 50,),
                const EditProfileImage(),
                const SizedBox(height: 24,),
                const defaultFormField(type: TextInputType.text, label: 'Full Name', prefix: Icons.person,),
                const SizedBox(height: 24,),
                const defaultFormField(type: TextInputType.emailAddress, label: 'Email', prefix: Icons.email,),
                const SizedBox(height: 24,),
                const defaultFormField(type: TextInputType.visiblePassword, label: 'Password', prefix: Icons.password,),
                const SizedBox(height: 50,),
                DefaultButton2(
                  onPressed: () {  },
                  text: 'Save',
                  size: 20,
                ),

              ],
            )
        ),
    );
  }
}
