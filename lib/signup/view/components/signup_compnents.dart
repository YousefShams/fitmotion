// ignore_for_file: non_constant_identifier_names
import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:onboarding/signup/controller/cubit.dart';
import '../../../shared/components/app_components.dart';
import '../../../shared/constants/app_consts.dart';
import 'package:country_picker/country_picker.dart';


Widget SignupLogo (size) {
  return SizedBox(
    width: double.infinity,
    child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
              height: size.width * 0.4,
              width: size.width * 0.4,
              decoration: const BoxDecoration(
                  color: AppStyles.signupCircleColor,//AppStyles.primaryColor,
                  shape: BoxShape.circle
              )
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(0,20,0,0),
            child: Image.asset('assets/images/signup.png', width: size.width*0.7),
          ),
        ]
    ),
  );
}

Widget SignupTitle () {
  return  Padding(
    padding: const EdgeInsets.fromLTRB(0,20,0,40),
    child: Text(
      "Register",
      style: AppStyles.signupTitleStyle(),
    ),
  );
}

Widget SignupTextField(String type, SignupCubit cubit) {

  TextInputType kt = TextInputType.text;
  String placeholder = "";
  IconData? icon = Icons.person;
  bool obscure = false;
  late TextEditingController controller;
  var pattern = RegExp(r"\w+(\s\w+)+");
  String errorMessage(type) {
    if(type == "Password") {
      return '''First Character Should be Uppercase.\nMinimum Password Length: 6 Chars.''';
    }
    else {
      return "Please Enter Your $type Correctly.";
    }
  }

    switch(type.toLowerCase()) {
      case "email": {
        kt = TextInputType.emailAddress;
        placeholder = "Email";
        icon = Icons.mail;
        pattern = RegExp(r"([a-zA-z]+(\w|_)*@[a-z]+(\.)[a-z]{3,})");
        controller = cubit.emailController;
      }
      break;

      case "password": {
        kt = TextInputType.visiblePassword;
        placeholder = "Password";
        icon = Icons.vpn_key_rounded;
        obscure = true;
        pattern = RegExp(r"[A-Z](\w){5,}");
        controller = cubit.passwordController;
      }
      break;

      case "full name": {
        placeholder = "Full Name";
        pattern = RegExp(r"[a-zA-Z]+(\s[a-zA-Z]+)+");
        controller = cubit.nameController;
      }
      break;

      case "city": {
        kt = TextInputType.text;
        placeholder = "City";
        icon = Icons.location_on_rounded;
        pattern = RegExp(r"[a-zA-Z]+(\s[a-zA-Z]+)*");
        controller = cubit.cityController;
      }
      break;
    }


    return AppComponents.DefaultTextField(
        keyboardType: kt,
        placeholder: placeholder,
        icon: icon,
        obscure: obscure,
        controller: controller,
        pattern : pattern,
        errorMessage: errorMessage(placeholder),
        autoValidate: cubit.autoValidate,
    );
  }

Widget SignupPhoneField(SignupCubit cubit) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(0,0,0,25),
    child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                  color: AppStyles.primaryColor.withOpacity(0.39),
                  offset: const Offset(0, 4),
                  blurRadius: 10
              )
            ]
        ),
        child: IntlPhoneField(
          controller: cubit.phoneController,
          showCountryFlag: false,
          decoration: InputDecoration(
            hintText: "Phone Number",
            labelStyle: TextStyle(
                color: Colors.grey[600],
                fontSize: 13
            ),
            prefixIcon: const Icon(Icons.phone_rounded),
            border: const OutlineInputBorder(
                borderSide: BorderSide.none
            ),
          ),
          initialCountryCode: "EG",
          textInputAction: TextInputAction.next,
          style: TextStyle(
              color: Colors.grey[600],
              fontSize: 13
          ),
          dropdownTextStyle: TextStyle(
              color: Colors.grey[600],
              fontSize: 13
          ),
          dropdownIcon: const Icon(Icons.arrow_drop_down_rounded),
          onChanged: (phone) {
            cubit.phoneChangeEvent(phone.completeNumber);
          },
        )
    ),
  );
}

Widget SignupGenderRadio(groupValue, Function changeEvent) {
  return Align(
    alignment: Alignment.topLeft,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(0,0,0,25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          const Text("Gender"),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  Radio(
                    value: "male",
                    groupValue: groupValue,
                    onChanged: (value){
                      changeEvent(value);
                    },
                    activeColor: AppStyles.primaryColorDarker,
                  ),
                  const Text("Male"),
                ],
              ),
              const Spacer(),
              Row(
                children: [
                Radio(
                value: "female",
                groupValue: groupValue,
                onChanged: (value){
                  changeEvent(value);
                },
                activeColor: AppStyles.primaryColorDarker,
              ),
                  const Text("Female"),
                ],
              ),
              const SizedBox( width: 40 )
            ],
          )
        ],
      ),
    ),
  );
}

Widget SignupTypeRadio(groupValue, Function changeEvent) {
  
  return Align(
    alignment: Alignment.topLeft,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(0,0,0,25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Type"),
          const SizedBox(height: 5),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                children: [
                  Radio(
                    value: "trainee",
                    groupValue: groupValue,
                    onChanged: (value){
                      changeEvent(value);
                    },
                    activeColor: AppStyles.primaryColorDarker,
                  ),
                  const Text("Trainee"),
                ],
              ),
              //const Spacer(),
              Row(
                children: [
                  Radio(
                    value: "fitness coach",
                    groupValue: groupValue,
                    onChanged: (value){
                      changeEvent(value);
                    },
                    activeColor: AppStyles.primaryColorDarker,
                  ),
                  const Text("Fitness Coach"),
                ],
              ),
              //const Spacer(),
              Row(
                children: [
                  Radio(
                    value: "yoga coach",
                    groupValue: groupValue,
                    onChanged: (value){
                      changeEvent(value);
                    },
                    activeColor: AppStyles.primaryColorDarker,
                  ),
                  const Text("Yoga Coach"),
                ],
              ),
              Row(
                children: [
                  Radio(
                    value: "physical therapist",
                    groupValue: groupValue,
                    onChanged: (value){
                      changeEvent(value);
                    },
                    activeColor: AppStyles.primaryColorDarker,
                  ),
                  const Text("Physical Therapist"),
                ],
              ),
              //const SizedBox( width: 10 )
            ],
          )
        ],
      ),
    ),
  );
}

Widget SignupAgeSlider(double value, Function changeEvent) {
  return Align(
    alignment: Alignment.topLeft,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(0,0,0,25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Age"),
          const SizedBox(height: 5),
          Slider(
            value: value,
            activeColor: AppStyles.primaryColor,
            thumbColor: Colors.blue,
            min: 5,
            max: 100,
            divisions: 95,
            label: value.round().toString(),
            onChanged: (value) {
              changeEvent(value);
            },
          ),
        ],
      ),
    ),
  );
}

Widget SignupWeightSlider(double value, Function changeEvent) {
  return Align(
    alignment: Alignment.topLeft,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(0,0,0,25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Weight"),
          const SizedBox(height: 5),
          Slider(
            value: value,
            activeColor: AppStyles.primaryColor,
            thumbColor: Colors.blue,
            min: 30,
            max: 200,
            divisions: 170,
            label: "${value.round().toString()} KG",
            onChanged: (value) {
              changeEvent(value);
            },
          ),
        ],
      ),
    ),
  );
}

Widget SignupUploadImageButton(imagePickerEvent) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(0,25,0,25),
    child: Align(
      alignment: Alignment.topLeft,
      child: AppComponents.DefaultButton(text: "Upload Profile Photo", size: 10, elevation: 0, onPressed: imagePickerEvent),
    ),
  );
}

Widget SignupUploadImageRow(cubit) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      SignupUploadImageButton(cubit.uploadProfilePhotoEvent),
      const Spacer(),
      //(cubit.imgUrl != "") ?
      //ClipRRect(
      //   borderRadius: BorderRadius.circular(7),
      //   child: Image.file(
      //     File(cubit.imgUrl.toString()),
      //     width: 40,
      //     height:40,
      //   ),
      // ) :
      ClipRRect(
        borderRadius: BorderRadius.circular(3),
        child: Image.asset(
          AppConsts.signupImageUrls[cubit.gender]["small"],
          width: 40,
          height:40,
        ),

      ),
      const SizedBox(width: 40)
    ],
  );
}

Widget SignupButton(pressedEvent) {
  return AppComponents.DefaultButton(text: "Signup", size: 23, elevation: 9, onPressed:pressedEvent );
}

Widget SignupErrorMessage(signupErrorMessage) {
  if (signupErrorMessage != null) {
    return Text(
      "$signupErrorMessage",
      textAlign: TextAlign.center,
      style: const TextStyle(
        color: Colors.red,
      ),);
  }
  else {
    return const SizedBox(width: 0, height: 0,);
  }
}

Widget SignupCountryPicker(context, placeholder, updateCountry) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(0,0,0,25),
    child: Container(
      decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(15),
          boxShadow: [BoxShadow(
                color: AppStyles.primaryColor.withOpacity(0.39),
                offset: const Offset(0, 4),
                blurRadius: 10
            )]
      ),
      child: TextFormField(
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: TextStyle(color: Colors.grey[600]),
            labelStyle: TextStyle(
                color: Colors.grey[600],
                fontSize: 13
            ),
            prefixIcon: const Icon(Icons.flag),
            border: const OutlineInputBorder(
                borderSide: BorderSide.none
            ),
          ),
          style: TextStyle(
              color: Colors.grey[600],
              fontSize: 13
          ),
          readOnly: true,
          onTap: (){
            showCountryPicker(
              context: context,
              showPhoneCode: true, // optional. Shows phone code before the country name.
              onSelect: (Country country) {
                updateCountry(country.name);
              },
            );
          }
      ),
    ),
  );
}