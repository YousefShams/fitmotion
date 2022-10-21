import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/signup/controller/states.dart';

class SignupCubit extends Cubit<SignupState> {

  SignupCubit() : super(SignupInitialState());

  static SignupCubit get(context) => BlocProvider.of(context);

  String gender = "female";
  String type = "trainee";
  double age = 25;
  double weight = 75;


  void genderToggleEvent (value) {
    gender = value;
    emit(GenderToggleState());
  }

  void typeToggleEvent (value) {
    type = value;
    emit(TypeToggleState());
  }

  void ageChangeEvent(value) {
    age = value;
    emit(AgeChangeState());
  }

  void weightChangeEvent(value) {
    weight = value;
    emit(WeightChangeState());
  }

}