import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:onboarding/shared/constants/string_consts.dart';
import 'package:onboarding/signup/controller/states.dart';
import 'package:onboarding/signup/model/user_model.dart';

class SignupCubit extends Cubit<SignupState> {

  SignupCubit() : super(SignupInitialState());

  static SignupCubit get(context) => BlocProvider.of(context);



  // STATE VARIABLES

  var formKey = GlobalKey<FormState>();

  // Text fields controllers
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
  String? imgUrl = "";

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


  void uploadProfilePhotoEvent() async {
    emit(ImageUploadLoadingState());

    try {
      XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
      imgUrl = image!.path;
      emit(ImageUploadSuccessState());
    }

    catch(error) {
      imgUrl = "";
      emit(ImageUploadErrorState());
    }
  }

  // Event that runs whenever we press Signup button
  void submitFormEvent() {
    if(formKey.currentState!.validate()) {
      // TODO: Create a new user with email and password (via Firebase Auth)
      // TODO: Save user data to the remote database (via Firebase Firestore)
      // TODO: Navigate to the home page
      User currentUser = User(
        name: nameController.text,
        email: emailController.text,
        password: passwordController.text,
        phone: phoneController.text,
        city: cityController.text,
        gender: gender,
        type: type,
        age: age,
        weight: weight,
        imageUrl: imgUrl.toString()
      );
    }
  }

}