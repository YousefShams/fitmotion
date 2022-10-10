import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:onboarding/Onboard/Controller/onboard_states.dart';
import 'package:onboarding/Onboard/Repository/onboard_repository.dart';

class OnboardCubit extends Cubit<OnboardStates> {
  //Initialization Steps
  OnboardCubit() : super(OnboardInitialState());
  static OnboardCubit get(context) => BlocProvider.of(context);

  //Variables
  int counter = 1;
  Box? box;

  void initDatabase() async {
    Map states = await OnboardRepository.initDatabase(
        counter: counter, box: box, emit: emit);
    counter = states["counter"];
    box = states["box"];
  }

  void increment() async {
    counter = await OnboardRepository.increment(
        counter: counter, box: box, emit: emit);
  }
}
