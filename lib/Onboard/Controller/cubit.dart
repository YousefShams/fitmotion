import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:onboarding/onboard/controller/onboard_states.dart';
//import 'package:onboarding/Onboard/Repository/onboard_repository.dart';

class OnboardCubit extends Cubit<OnboardStates> {

  //Initialization Steps
  OnboardCubit() : super(OnboardInitialState());
  static OnboardCubit get(context) => BlocProvider.of(context);


  //State Variables
  Box? box;
  int counter = 1;
  String rightButtonText= "Next";
  String leftButtonText= "Skip";


  //Events
  void initDatabase() async {

    emit(DatabaseLoadingState());
    box = await Hive.openBox("onboard");
    await box!.put(0, {"page": 1});
    //var dbCounter = CurrentPage.fromDB(box!.get(0));
    counter = box?.get(0).page;
    emit(DatabaseSuccessState());
    
    /* Map states = await OnboardRepository.initDatabase(counter: counter, box: box, emit: emit);
    counter = states["counter"];
    box = states["box"];
    */
  }


  void rightButtonEvent(PageController controller, BuildContext context) {

    if (counter == 1) {
      counter++;
      controller.nextPage(duration: const Duration(seconds: 1), curve: Curves.easeInOut);
      emit(OnboardCounterIncrementState());
    }

    else if (counter == 2) {
      controller.nextPage(duration: const Duration(seconds: 1), curve: Curves.easeInOut);
      counter=3;
      rightButtonText= "Login";
      leftButtonText = "Signup";
      emit(OnboardCounterIncrementState());
    }

    else if (counter ==3) {
        //Navigate to Login Page
        Navigator.pushReplacementNamed(context, "/login");
    }



   //counter = await OnboardRepository.increment(counter: counter, box: box, emit: emit);
  }


  void leftButtonEvent(PageController controller, BuildContext context) {
    
    if( counter != 3 ) {
      controller.jumpToPage(2);
      counter = 3;
      rightButtonText= "Login";
      leftButtonText = "Signup";
      emit(OnboardSkipState());
    }

    else if ( counter == 3 ) {
      //Navigate to Signup Page
      Navigator.pushReplacementNamed(context, "/signup");
    }

  }

}
