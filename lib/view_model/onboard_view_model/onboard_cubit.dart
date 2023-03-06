import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/repository/user_repository.dart';
import 'package:onboarding/shared/constants/app_routes.dart';
import '../../shared/constants/assets_data.dart';
import '../../shared/constants/app_strings.dart';
import '../../shared/constants/database_keys.dart';
import 'onboard_states.dart';


class OnboardCubit extends Cubit<OnboardStates> {

  //Initialization Steps
  final UserRepository userRepo;
  OnboardCubit(this.userRepo) : super(OnboardInitialState());
  static OnboardCubit get(context) => BlocProvider.of(context);


  //STATE VARIABLES
  final onBoard = List.generate(3, (index) =>
     {
       "image": AssetsData.onBoardImages[index],
       "title": AppStrings.onBoardTitles[index],
       "caption": AppStrings.onBoardCaptions[index]
     }
  );

  int pageIndex = 0;
  List<bool> isLoaded = [false,false,false];

  String rightButtonText= "Next";
  String leftButtonText= "Skip";


  //EVENTS

  // This event is runs whenever the onboard page changes
  void pageChangeEvent(currentPageIndex) {

    pageIndex = currentPageIndex;

    // if the counter (page number) is not the last, then the text of the
    // two buttons are "Next" , "Skip"
    if(pageIndex != onBoard.length-1) {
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
    if (pageIndex != onBoard.length-1) {
      controller.nextPage(duration: const Duration(seconds: 1), curve: Curves.easeInOut);
    }

    // if the page number is 2 (last page) then we go to the login page
    else {
      //Navigate to Login Page
      userRepo.saveDataInLocal(dbName: DatabaseKeys.authBoxKey,
          value: {DatabaseKeys.isOnBoardUserKey: false});
      Navigator.pushReplacementNamed(context, AppRoutes.loginRoute);
    }

  }


  // This event is responsible for handling the press of the left button
  void leftButtonEvent(PageController controller, BuildContext context) {

    // if the counter (page number) is not the last, then we jump to last page
    if( pageIndex != onBoard.length -1) {
      controller.jumpToPage(onBoard.length-1);
    }

    // if the page number is 2 (last page) then we go to the signup page
    else if ( pageIndex == onBoard.length-1 ) {
      userRepo.saveDataInLocal(dbName: DatabaseKeys.authBoxKey,
          value: {DatabaseKeys.isOnBoardUserKey: false});
      Navigator.pushReplacementNamed(context, AppRoutes.signupRoute);
    }

  }

  void animationOnLoadedEvent(i) {
    isLoaded[i] = true;
    emit(AnimationLoadedState());
  }

}
