import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:onboarding/view/profile_view/components/profile_widget.dart';
import 'package:onboarding/view/profile_view/components/text_field_widget.dart';
import 'app_bar.dart';
import 'button_widget.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});


  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: buildAppBar(context),
    body: ListView(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      physics: const BouncingScrollPhysics(),
      children: [
        const SizedBox(height: 24,),
        ProfileWidget(
          imagePath: "https://avatars.githubusercontent.com/u/55052983?v=4",
          isEdit:true,
          onClicked:() async{
              final image = await ImagePicker().pickImage(source: ImageSource.gallery);
              if(image == null ) return;
              //final path= image.path;
              //final imageFile = File(path);
              //setState(()=>user=user.copy(imagePath: newImage.path));
            },
        ),
        const SizedBox(height: 24,),
        TextFieldWidget(
          label:'Full Name',
          text: "John Doe",
          //copy(built in method): current user info to the edit page and manipulate it
          onChanged:(name)=> {}//user = user.copy(name:name),
        ),
        const SizedBox(height: 24,),
        TextFieldWidget(
          label:'Email',
          text: "johnDoe@gmail.com",
          onChanged:(email)=> {}//user=user.copy(email: email),
        ),
        const SizedBox(height: 24,),
        ButtonWidget(
            text:'Save',
            onClicked: () {
                //UserPreferences.setUser(user);
                Navigator.of(context).pop();
              },

          ),

      ],
    ),
  );
}
