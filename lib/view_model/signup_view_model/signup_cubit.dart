import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:onboarding/repository/encryption_repository.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/constants/database_keys.dart';
import 'package:onboarding/shared/services/utils.dart';
import '../../model/user_model.dart';
import '../../repository/authentication_repository.dart';
import 'signup_states.dart';
import 'package:image_picker/image_picker.dart';
import 'package:onboarding/shared/routes/app_routes.dart';
import 'dart:io';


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
  bool autoValidate = false;
  bool isSignedUp = false;
  String phoneNumber = "";
  String? imgUrl;
  LatLng location = const LatLng(0, 0);
  bool isOnMap = false;
  bool imageLoading = false;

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
    imageLoading = true;
    emit(ImageUploadLoadingState());

    try {
      XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 50);
      final ref = FirebaseStorage.instance.ref().child(image!.name);
      debugPrint(image.path);
      final upload = ref.putFile(File(image.path));
      final snapshot = await upload.whenComplete((){});
      imgUrl = await snapshot.ref.getDownloadURL();
      debugPrint(imgUrl);
      imageLoading = false;
      emit(ImageUploadSuccessState());
    }

    catch(error) {
      Utils.showToastMessage(AppStrings.errorOccurred);
      imageLoading = false;
      emit(ImageUploadErrorState());
    }
  }

  void updateCountry(name) {
      country = name;
      emit(CountryChangeState());
  }

  void phoneChangeEvent(number) {
    phoneNumber = number;
    emit(PhoneChangeState());
  }

  void locationChangeEvent(newLocation) {
    location = newLocation;
    emit(LocationChangeState());
  }

  void changeViewEvent() {
    isOnMap = !isOnMap;
    emit(ViewChangeState());
  }

  // Event that runs whenever we press Signup button
  Future submitFormEvent(context) async{

    if((formKey.currentState!.validate() && type==DBKeys.remoteTraineeKey)
        || (formKey.currentState!.validate() && type!=DBKeys.remoteTraineeKey && location.latitude!=0)) {

      emit(SignUpLoadingState());

      final authRepo = AuthRepository();

      UserModel user = UserModel(
        name: nameController.text,
        email: emailController.text,
        id: emailController.text,
        password: EncryptionRepository.encryptPassword(passwordController.text),
        phone: phoneNumber,
        city: cityController.text,
        gender: gender,
        type: type,
        age: age,
        weight: weight,
        country: country,
        imgUrl: imgUrl,
        lat: location.latitude,
        lng: location.longitude
      );

      authRepo.signUpUser(user, passwordController.text).then((value) {
        Navigator.pushNamedAndRemoveUntil(context, AppRoutes.mainRoute, (_) => false);
        emit(SignUpSuccessState());
      }).onError((error, _) {
        emit(SignUpErrorState(error.toString()));
      });

    }

    else {
      autoValidate = true;
      emit(ValidationErrorState());
    }
  }


  @override
  Future<void> close() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    cityController.dispose();
    return super.close();
  }
}

