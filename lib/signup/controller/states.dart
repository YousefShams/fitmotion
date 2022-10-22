
abstract class SignupState {}

class SignupInitialState extends SignupState {}

class GenderToggleState extends SignupState {}

class TypeToggleState extends SignupState {}

class AgeChangeState extends SignupState {}

class WeightChangeState extends SignupState {}

class ImageUploadLoadingState extends SignupState {}
class ImageUploadSuccessState extends SignupState {}
class ImageUploadErrorState extends SignupState {}