
abstract class SignupState {}

class SignupInitialState extends SignupState {}

class GenderToggleState extends SignupState {}

class TypeToggleState extends SignupState {}

class HeightChangeState extends SignupState {}

class WeightChangeState extends SignupState {}

class CountryChangeState extends SignupState {}

class PhoneChangeState extends SignupState {}

class LocationChangeState extends SignupState {}

class ViewChangeState extends SignupState {}

class ValidationErrorState extends SignupState {}

class ImageUploadLoadingState extends SignupState {}
class ImageUploadSuccessState extends SignupState {}
class ImageUploadErrorState extends SignupState {}

class SignUpLoadingState extends SignupState {}

class SignupMusicLoadingState extends SignupState {}

class SignUpSuccessState extends SignupState {}
class SignUpErrorState extends SignupState {
  final String error;
  SignUpErrorState(this.error);
}

