import 'dart:math';
import 'package:facebook_app_events/facebook_app_events.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:fitmotion/shared/constants/database_keys.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitmotion/model/weight_data.dart';
import 'package:fitmotion/repository/encryption_repository.dart';
import 'package:fitmotion/shared/constants/app_strings.dart';
import 'package:fitmotion/shared/constants/general_constants.dart';
import 'package:fitmotion/shared/enums/user_goals_enum.dart';
import 'package:fitmotion/shared/services/utils.dart';
import '../../main.dart';
import '../../model/user_model.dart';
import '../../repository/authentication_repository.dart';
import '../../repository/user_repository.dart';
import 'signup_states.dart';
import 'package:image_picker/image_picker.dart';
import 'package:fitmotion/shared/routes/app_routes.dart';
import 'dart:io';


class SignupCubit extends Cubit<SignupState> {

  final UserRepository _userRepo;
  SignupCubit(this._userRepo) : super(SignupInitialState());

  static SignupCubit get(context) => BlocProvider.of(context);


  // STATE VARIABLES
  var formKey = GlobalKey<FormState>();
  final pageController = PageController();
  int currentPage = 0;
  int maxPageIndex = 5;

  // Text-fields controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameFocusNode = FocusNode();
  final emailFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();

  //Initial values to the radios and sliders
  String gender = "female";
  UserGoal goal = UserGoal.stayFit;
  double height = 170;
  double weight = 75;
  bool autoValidate = false;
  String? imgUrl;
  double initialLevel = GeneralConstants.initialLevelValues.first;
  double initialActivityLevel = GeneralConstants.initialLevelValues[1];
  bool imageLoading = false;
  bool isFormValid = false;
  final genderController = ScrollController();
  bool isGenderDragEnd = true;
  bool audioDownloaded = false;
  double musicDownloadedPercentage = 0;
  DateTime? loadingStartTime;

  // EVENTS

  // Event that runs whenever we press Signup button
  Future signUp(context) async{

    await downloadMusic();

    if(isFormValid && audioDownloaded) {

      emit(SignUpLoadingState());

      final authRepo = AuthRepository();

      UserModel user = UserModel(
        name: nameController.text,
        email: emailController.text,
        id: emailController.text,
        password: EncryptionRepository.encryptPassword(passwordController.text),
        gender: gender,
        height: height.toInt(),
        weights: [WeightData(weight.toInt(), DateTime.now())],
        goal : goal,
        imgUrl: imgUrl,
        initialLevel: initialLevel,
        activityLevel: initialActivityLevel
      );


      try {
        await authRepo.signUpUser(user, passwordController.text);
        await FacebookAppEvents().logCompletedRegistration(registrationMethod: "email");
        await FirebaseAnalytics.instance.logSignUp(signUpMethod: "email");
        navigatorKey.currentState?.pushNamedAndRemoveUntil(AppRoutes.mainRoute, (_) => false);
        emit(SignUpSuccessState());
      }

      catch(e) {
        currentPage = 0;
        isFormValid = false;
        emit(SignUpErrorState(e.toString()));
      }

    }

    else {
      autoValidate = true;
      if(!isFormValid) emit(ValidationErrorState());
    }
  }

  void genderToggleEvent (value) {
    gender = value;
    emit(GenderToggleState());
  }

  void initScrollListeners() {
    genderController.addListener(() { emit(SignUpSuccessState()); });
  }

  void onGenderDrag(bool isTapDown) {
    isGenderDragEnd = !isTapDown;
    if(isGenderDragEnd) {
      Future.delayed(const Duration(milliseconds: 0), (){
        genderController.animateTo(genderScrollPercentage.roundToDouble()*genderController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 100), curve: Curves.linear);
      });
    }
    emit(SignUpSuccessState());
  }

  double get genderScrollPercentage  {
    if(!genderController.hasClients) return 0;
    final minPos = genderController.position.minScrollExtent;
    final maxPos = genderController.position.maxScrollExtent;
    final currentPos = genderController.position.pixels;
    final result = (currentPos-minPos) / (maxPos - minPos);
    return result;
  }

  void goalToggleEvent (UserGoal value) {
    goal = value;
    emit(SignUpSuccessState());
  }

  void levelToggleEvent (Object value) {
    initialLevel = value as double;
    emit(SignUpSuccessState());
  }

  void activityLevelToggleEvent (Object value) {
    initialActivityLevel = value as double;
    emit(SignUpSuccessState());
  }

  // Event that runs whenever we change the value of age slider
  void heightChangeEvent(value) {
    height = value;
    emit(HeightChangeState());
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
      XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery,
          imageQuality: 40, maxHeight: 450);
      final imgName = emailController.text.isEmpty ? image!.name : emailController.text;
      final ref = FirebaseStorage.instance.ref().child("${DBKeys.storageImagesPath}/$imgName");
      final upload = ref.putFile(File(image!.path));
      final snapshot = await upload.whenComplete((){});
      imgUrl = await snapshot.ref.getDownloadURL();
      imageLoading = false;
      emit(ImageUploadSuccessState());
    }

    catch(error) {
      Utils.showToastMessage(AppStrings.errorOccurred);
      imageLoading = false;
      emit(ImageUploadErrorState());
    }
  }

  void updateMusicDownloadedPercentageNumber(double percentage) {
    musicDownloadedPercentage = percentage;
    emit(SignupMusicLoadingState());
  }

  Future downloadMusic() async {
    try {
      loadingStartTime = null;
      emit(SignupMusicLoadingState());
      final hasAudio = await _userRepo.hasMusicFiles();
      if(!hasAudio) {
        final isConnected = await Utils.isConnected();
        if(isConnected) {
          loadingStartTime = DateTime.now();
          await _userRepo.downloadMusicFiles(updateLoadingUI: updateMusicDownloadedPercentageNumber)
              .timeout(const Duration(minutes: 4), onTimeout: (){ throw Exception("");});
          audioDownloaded = true;
        } else {
          audioDownloaded = false;
          throw Exception("");
        }
      } else {
        audioDownloaded = true;
      }
      emit(SignUpSuccessState());
    }
    catch(e) {
      audioDownloaded = false;
      currentPage = 0;
      emit(SignUpErrorState(AppStrings.connectionError));
    }
  }

  Future onPageChange(bool next, BuildContext context) async {

    if(currentPage == maxPageIndex && next) {
      await signUp(context);
    }

    else {
      if(currentPage == 0) {
        isFormValid = formKey.currentState!.validate();
      } else if (currentPage==1) {
        gender = genderScrollPercentage.round()==0 ? "male" : "female";
      }
      if(isFormValid) {
        currentPage = max(currentPage + ((next) ? 1 : -1), 0);
        pageController.animateToPage(currentPage,
            duration: const Duration(seconds: 1), curve: Curves.easeInOut);
        emit(SignUpSuccessState());
      }
    }
  }

  @override
  Future<void> close() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    genderController.dispose();
    return super.close();
  }
}

