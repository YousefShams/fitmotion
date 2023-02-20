abstract class ProfileStates{}

class ProfileInitialState extends ProfileStates {}

class ProfileImageChangeState extends ProfileStates {}

class ProfileUserUpdateState extends ProfileStates {}

class ProfileLoadingState extends ProfileStates{}

class ProfileSuccessState extends ProfileStates{}

class ProfileSaveSuccessState extends ProfileStates{}

class ProfileErrorState extends ProfileStates{}

class OpenProfileImagePickerState extends ProfileStates{}

class ProvideProfileImagePathState extends ProfileStates{
  final String? imagePath;
  ProvideProfileImagePathState ({this.imagePath});
}

class SaveProfileChangesState extends ProfileStates{}

