import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:onboarding/Onboard/Controller/onboard_states.dart';
//import 'package:onboarding/Onboard/Repository/onboard_repository.dart';

import '../Model/current_page.dart';

class OnboardCubit extends Cubit<OnboardStates> {

  //Initialization Steps
  OnboardCubit() : super(OnboardInitialState());
  static OnboardCubit get(context) => BlocProvider.of(context);


  //State Variables
  int counter = 1;
  Box? box;


  //Events
  void initDatabase() async {

    emit(DatabaseLoadingState());
    box = await Hive.openBox("onboard");
    await box!.put(0, {"page": 1});
    var dbCounter = CurrentPage.fromDB(box!.get(0));
    counter = dbCounter.page;
    emit(DatabaseSuccessState());
    
    /* Map states = await OnboardRepository.initDatabase(counter: counter, box: box, emit: emit);
    counter = states["counter"];
    box = states["box"];
    */
  }


  void increment() async {

    if (counter < 3) {
      counter++;
      await box!.put(0, CurrentPage.inDB(page: counter));
      emit(OnboardCounterIncrementState());
    }
   //counter = await OnboardRepository.increment(counter: counter, box: box, emit: emit);
  }

  void onBoardSkip() {
    counter = 3;
    emit(OnboardSkipState());
  }

}
