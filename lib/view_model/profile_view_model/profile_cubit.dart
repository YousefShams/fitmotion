// ignore_for_file: curly_braces_in_flow_control_structures
import 'dart:io';
import 'dart:math';
import 'package:collection/collection.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:fitmotion/shared/enums/activity_type_enum.dart';
import 'package:fitmotion/shared/services/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:fitmotion/main.dart';
import 'package:fitmotion/model/exercise_chart_model.dart';
import 'package:fitmotion/model/user_model.dart';
import 'package:fitmotion/repository/user_repository.dart';
import 'package:fitmotion/shared/constants/app_strings.dart';
import 'package:fitmotion/shared/constants/assets_data.dart';
import 'package:fitmotion/shared/constants/database_keys.dart';
import 'package:fitmotion/shared/services/utils.dart';
import 'package:fitmotion/view_model/profile_view_model/profile_states.dart';
import '../../shared/services/exercise_variables.dart';


class ProfileCubit extends Cubit<ProfileStates> {

  final UserRepository userRepo;
  ProfileCubit(this.userRepo) : super(ProfileInitialState());


  final poses = ExerciseVariables.getCurrentExercises();
  List<ExerciseChartModel> trackers = [];
  int maxYValueChart = 0;
  final TextEditingController controller = TextEditingController();
  late String imgUrl;
  late UserModel user;
  XFile? pickedImage;
  File? pickedImageFile;
  final weightController = TextEditingController();



  //logic
  //create object to call this cubit from this object

  //call things from class without take object from the class--> static
  static ProfileCubit get(context) => BlocProvider.of(context);


  Future pickImage(bool fromGallery) async {
    emit(ProfileLoadingState());
    final imgSource = (fromGallery) ? ImageSource.gallery : ImageSource.camera;
    try {
      pickedImage = await ImagePicker().pickImage(source: imgSource,
          imageQuality: 40, maxHeight: 450);
      if(pickedImage!= null) {
        pickedImageFile = File(pickedImage!.path);
      }
      emit(ProfileSuccessState());
    }

    on PlatformException catch(e) {
      Utils.showToastMessage('Failed to pick image: ${e.message}');
    }

  }

  Future onSave() async {

    try {
      emit(ProfileLoadingState());
      bool imageDone = false;
      bool nameDone = false;

      if(pickedImage == null) imageDone = true;
      if(controller.text.isEmpty) nameDone = true;

      if(pickedImage != null) {

        final ref = FirebaseStorage.instance.ref().child("${DBKeys.storageImagesPath}/${user.email}");
        final upload = ref.putFile(File(pickedImage!.path));
        final snapshot = await upload.whenComplete((){}).timeout(
            const Duration(seconds: 25), onTimeout: (){ throw Exception(); });
        imgUrl = await snapshot.ref.getDownloadURL();

        await userRepo.saveDataInLocal(dbName: DBKeys.userBoxKey, value: {DBKeys.imgUrlUserKey: imgUrl,});

        await userRepo.updateCurrentUserInRemote(key: DBKeys.imgUrlUserKey,
            value: imgUrl).then((_){
          imageDone = true;
          if(nameDone && imageDone) emit(ProfileSaveSuccessState());
        }).onError((error, _){
          Utils.showToastMessage(AppStrings.connectionError);
          emit(ProfileErrorState());
        });
      }

      if(controller.text.isNotEmpty) {
        await userRepo.saveDataInLocal(dbName: DBKeys.userBoxKey, value: {DBKeys.nameUserKey: controller.text});
        await userRepo.updateCurrentUserInRemote(key: DBKeys.nameUserKey, value: controller.text).then((_){
          nameDone = true;
          if(nameDone && imageDone) emit(ProfileSaveSuccessState());
        }).onError((error, _){
          Utils.showToastMessage(AppStrings.connectionError);
        });
      }
    }
    catch(e) {
      Utils.showToastMessage(AppStrings.connectionError);
    }

  }

  Future getUser() async {
     emit(ProfileLoadingState());
     user = (userRepo.getCurrentUserFromLocal())!;
     if(user.imgUrl == null || user.imgUrl == "") {
       imgUrl= (user.gender == 'female') ? AssetsData.femaleLarge :AssetsData.maleLarge;
     }
     else {
       imgUrl = user.imgUrl!;
     }
     emit(ProfileUserUpdateState());
  }

  Future getChartTrackers() async {
    trackers = await userRepo.getExerciseChartTrackerFromLocal();
    final exercisesNumbers = trackers.map((e) => e.exercisesPerDay).toList();
    final caloriesBurnt = trackers.map((e) => e.calsPerDay).toList();
    final minutesSpent = trackers.map((e) => e.minsPerDay).toList();
    maxYValueChart = max(exercisesNumbers.max,max(caloriesBurnt.max, minutesSpent.max.toInt()));
    emit(ProfileSuccessState());
  }

  void submitNewWeight() async {
    if(weightController.text.isNotEmpty) {
      user.addWeight(int.parse(weightController.text));
      await userRepo.saveCurrentUserInLocal(user.toDatabase());
      navigatorKey.currentState?.pop();
      emit(ProfileSuccessState());
    }
  }

  @override
  Future close() async {
    controller.dispose();
    super.close();
  }

}