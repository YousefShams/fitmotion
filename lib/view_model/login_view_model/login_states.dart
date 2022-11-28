abstract class LoginStates {}

class OnPressedButton extends LoginStates{}

class RememberMeButtonIsTrueState extends LoginStates{}

class AuthLoadingState extends LoginStates{}
class AuthSuccessState extends LoginStates{}
class AuthErrorState extends LoginStates{
  String? error;
  AuthErrorState(this.error);
}

class AnimationLoadedState extends LoginStates{}

