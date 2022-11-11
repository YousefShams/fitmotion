import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
//import 'package:image_picker/image_picker.dart';
import 'package:onboarding/signup/controller/states.dart';
import 'package:onboarding/signup/model/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignupCubit extends Cubit<SignupState> {

  SignupCubit() : super(SignupInitialState());

  static SignupCubit get(context) => BlocProvider.of(context);


  // STATE VARIABLES
  var formKey = GlobalKey<FormState>();

  // Text-fields controllers
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController cityController = TextEditingController();


  //Initial values to the radios and sliders
  String gender = "female";
  String type = "trainee";
  double age = 25;
  double weight = 75;
  String country = "Egypt";
  String? signupErrorMessage;
  bool autoValidate = false;
  bool isSignedUp = false;
  String phoneNumber = "";


  // EVENTS

  // Event that runs whenever we change the value of gender radio button
  void genderToggleEvent (value) {
    gender = value;
    emit(GenderToggleState());
  }

  // Event that runs whenever we change the value of type radio button
  void typeToggleEvent (value) {
    type = value;
    emit(TypeToggleState());
  }

  // Event that runs whenever we change the value of age slider
  void ageChangeEvent(value) {
    age = value;
    emit(AgeChangeState());
  }

  // Event that runs whenever we change the value of weight slider
  void weightChangeEvent(value) {
    weight = value;
    emit(WeightChangeState());
  }

  // Event that runs whenever we press the upload profile photo button
  void uploadProfilePhotoEvent() async {
    //emit(ImageUploadLoadingState());

    // try {
    //   XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
    //   imgUrl = image!.path;
    //   emit(ImageUploadSuccessState());
    // }
    //
    // catch(error) {
    //   imgUrl = "";
    //   emit(ImageUploadErrorState());
    // }
  }

  void updateCountry(name) {
      country = name;
      emit(CountryChangeState());
  }

  void phoneChangeEvent(number) {
    phoneNumber = number;
    emit(PhoneChangeState());
  }
  // Event that runs whenever we press Signup button
  Future submitFormEvent() async{

    if(formKey.currentState!.validate()) {

      emit(SignUpLoadingState());

      UserModel currentUserModel = UserModel(
        name: nameController.text,
        email: emailController.text,
        id: emailController.text,
        password: passwordController.text,
        phone: phoneNumber,
        city: cityController.text,
        gender: gender,
        type: type,
        age: age,
        weight: weight,
        country: country,
      );

      Map<String, dynamic> user = currentUserModel.toDatabase();

      try {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: currentUserModel.email,
          password: currentUserModel.password,
        );

        if(user["type"] != "trainee") {
          await FirebaseFirestore.instance.collection("coaches").doc(user["id"]).set(user);
        }

        await FirebaseFirestore.instance.collection("users").doc(user["id"]).set(user);


        signupErrorMessage = null;
        //String? currUserEmail = FirebaseAuth.instance.currentUser?.email;

        Box userBox = await Hive.openBox("user");
        await userBox.put("isSignedIn", true);
        await userBox.put("data", user);

        emit(SignUpSuccessState());
      }
      
      on FirebaseException catch(error) {
        signupErrorMessage = error.message;
        emit(SignUpErrorState());
      }
    }

    else {
        autoValidate = true;
        signupErrorMessage = "Please Enter Your Data Correctly";
        emit(ValidationErrorState());
    }
  }

}