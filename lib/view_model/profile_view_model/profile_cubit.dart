import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:onboarding/model/user_model.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/constants/assets_data.dart';
import 'package:onboarding/shared/constants/database_keys.dart';
import 'package:onboarding/shared/services/utils.dart';
import 'package:onboarding/view_model/profile_view_model/profile_states.dart';
import '../../shared/constants/app_strings.dart';
import '../../shared/services/exercise_variables.dart';


class ProfileCubit extends Cubit<ProfileStates>
{

  final UserRepository userRepo;
  ProfileCubit(this.userRepo) : super(ProfileInitialState());
  final poses = ExerciseVariables.getCurrentPoses();
  late UserModel newUserData;



  //logic
  //create object to call this cubit from this object

  //call things from class without take object from the class--> static
  static ProfileCubit get(context)=>BlocProvider.of(context);

  final TextEditingController controller = TextEditingController();
  late String imgUrl;
  late UserModel user;
  XFile? pickedImage;
  File? pickedImageFile;
  //Edit Profile Page

  Future pickImage(bool fromGallery) async {
    emit(ProfileLoadingState());
    final imgSource = (fromGallery) ? ImageSource.gallery : ImageSource.camera;
    try {
      pickedImage = await ImagePicker().pickImage(source: imgSource, imageQuality: 35);
      print("IMAGE PICKED: ${pickedImage}");
      if(pickedImage!= null) {
        pickedImageFile = File(pickedImage!.path);
        emit(ProfileSuccessState());
      }
    }

    on PlatformException catch(e) {
      Utils.showToastMessage('Failed to pick image: ${e.message}');
    }

  }

  Future onSave() async {
    emit(ProfileLoadingState());
    try {
      if(pickedImage != null) {

        final ref = FirebaseStorage.instance.ref().child(user.email);
        final upload = ref.putFile(File(pickedImage!.path));
        final snapshot = await upload.whenComplete((){});
        imgUrl = await snapshot.ref.getDownloadURL();

        await userRepo.saveDataInLocal(dbName: DatabaseKeys.userBoxKey, value: {DatabaseKeys.imgUrlUserKey: imgUrl,});
        await userRepo.updateCurrentUserInRemote(key: DatabaseKeys.imgUrlUserKey, value: imgUrl);
      }

      if(controller.text.isNotEmpty) {
        await userRepo.saveDataInLocal(dbName: DatabaseKeys.userBoxKey, value: {DatabaseKeys.nameUserKey: controller.text});
        await userRepo.updateCurrentUserInRemote(key: DatabaseKeys.nameUserKey, value: controller.text);
      }
      emit(ProfileSaveSuccessState());
    }

    catch(error) {
      Utils.showToastMessage(AppStrings.errorOccurred);
      emit(ProfileErrorState());
    }
  }

  Future getUser() async {
     emit(ProfileLoadingState());
     user = await userRepo.getCurrentUserFromLocal();
     try{
       if(user.imgUrl == null) {
         imgUrl= (user.gender == 'female') ? AssetsData.femaleLarge :AssetsData.maleLarge;
       }
       else {
         imgUrl = user.imgUrl!;
       }
     }
     on FirebaseException catch(error) {
      Utils.showToastMessage(error.message);
      //final viewModel = ProgressPage(UserRepository(LocalApi(), RemoteApi()));
      imgUrl= (user.gender == 'female') ? AssetsData.femaleLarge :AssetsData.maleLarge;
     }

     emit(ProfileUserUpdateState());
  }

}