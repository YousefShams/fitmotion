import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/login/controller/states.dart';

class ButtonCubit extends Cubit<ButtonStates> {

  ButtonCubit(): super(onPressedButton());
  static  ButtonCubit get(context)=>BlocProvider.of(context);

  bool value=false;

  void rememberMeButtonIsTrue () {
    value=!value;
    emit(rememberMeButtonIsTrue_State()); //here
  }

}
