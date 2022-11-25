import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:onboarding/shared/constants/app_routes.dart';

import '../../shared/constants/assets_data.dart';
import '../../shared/constants/string_consts.dart';
import 'onboard_states.dart';


class OnboardCubit extends Cubit<OnboardStates> {

  //Initialization Steps
  OnboardCubit() : super(OnboardInitialState());
  static OnboardCubit get(context) => BlocProvider.of(context);


  //STATE VARIABLES
  final onBoard = List.generate(3, (index) =>
      {
        "image": AssetsData.onBoardImages[index],
        "title": StringConsts.onBoardTitles[index],
        "caption": StringConsts.onBoardCaptions[index]
      }
  );
  Box? database;
  int counter = 0;
  List<double> currentOpacity = [1,1,1];
  String rightButtonText= "Next";
  String leftButtonText= "Skip";


  //EVENTS


  //This event is responsible for creating the onboard local database
  // or opening it if it actually exists and save the database to the var database
  void initDatabase() async {
    emit(DatabaseLoadingState());
    database = await Hive.openBox("user");
    emit(DatabaseSuccessState());
  }


  // This event is runs whenever the onboard page changes
  void pageChangeEvent(newCounter) {

    counter = newCounter;

    // if the counter (page number) is not the last, then the text of the
    // two buttons are "Next" , "Skip"
    if(counter != 2) {
      rightButtonText= "Next";
      leftButtonText = "Skip";
    }

    // if the counter (page number) is the last, then the text of the
    // two buttons are "Login" , "Signup"
    else {
      rightButtonText= "Login";
      leftButtonText = "Signup";
    }
    emit(OnboardChangeState());
  }



  // This event is responsible for handling the press of the right button
  void rightButtonEvent(PageController controller, BuildContext context) {

    // if the counter (page number) is not the last, then we go to next page
    if (counter != 2) {
      controller.nextPage(duration: const Duration(seconds: 1), curve: Curves.easeInOut);
    }

    // if the page number is 2 (last page) then we go to the login page
    else {
      //Navigate to Login Page
      Navigator.pushReplacementNamed(context, AppRoutes.loginRoute);

      //Saving a false boolean in the local database, it represents that user
      //shouldn't see the onboard page anymore when the user restart the app
      database?.put("isOnBoard", false);
    }
  }


  // This event is responsible for handling the press of the left button
  void leftButtonEvent(PageController controller, BuildContext context) {

    // if the counter (page number) is not the last, then we jump to last page
    if( counter != 2 ) {
      controller.jumpToPage(2);
    }

    // if the page number is 2 (last page) then we go to the signup page
    else if ( counter == 2 ) {
      database?.put("isOnBoard", false);
      Navigator.pushReplacementNamed(context, AppRoutes.signupRoute);
    }

  }


  void animationOnLoadedEvent(i) {
    currentOpacity[i]=0;
    emit(AnimationLoadedState());
  }
}
