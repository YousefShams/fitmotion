import 'package:onboarding/onboard/Controller/onboard_states.dart';

abstract class OnboardStates {}

class OnboardInitialState extends OnboardStates {}

class OnboardChangeState extends OnboardStates {}

class DatabaseLoadingState extends OnboardStates {}
class DatabaseSuccessState extends OnboardStates {}
class DatabaseErrorState extends OnboardStates {}

class AnimationLoadedState extends OnboardStates {}
