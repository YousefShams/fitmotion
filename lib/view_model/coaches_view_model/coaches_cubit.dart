// ignore_for_file: non_constant_identifier_names
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/data/remote_api.dart';
import 'package:onboarding/repository/coaches_repository.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import '../../data/local_api.dart';
import '../../model/user_model.dart';
import '../../repository/user_repository.dart';
import '../../shared/services/utils.dart';
import '../main_view_model/main_cubit.dart';
import 'coaches_states.dart';

class CoachesCubit extends Cubit<CoachesStates> {

  CoachesCubit() : super(CoachesInitialState());

  static CoachesCubit get(context) => BlocProvider.of(context);

  //STATES
  List<UserModel> coaches = [];

  List<UserModel> viewCoaches = [];

  String? coachesErrorMessage;

  bool isSearchedCoachesFound = true;

  bool isConnected = true;

  final coachesRepo = CoachesRepository(RemoteApi());

  final userRepo = UserRepository(LocalApi(), RemoteApi());

  //EVENTS
  Future GetCoachesData (MainCubit mainCubit, {refresh = false}) async {
    if(mainCubit.allCoaches.isEmpty || refresh) {

      emit(CoachesLoadingState());

      isConnected = await Utils.isConnected();

      if(isConnected) {
        try {
          final userData = await userRepo.getCurrentUserFromLocal();
          final unorderedCoaches = await coachesRepo.getAllCoaches().timeout(const Duration(seconds: 15));
          coaches = coachesRepo.formatCoaches(unorderedCoaches, userData);
          viewCoaches = coaches.toList();
          mainCubit.SetCoaches(coaches);
          coachesErrorMessage = null;
          emit(CoachesSuccessState());
        }

        catch(error) {
          Utils.showToastMessage(AppStrings.connectionError);
          emit(CoachesErrorState());
        }
      }

      else {
        Utils.showToastMessage(AppStrings.connectionError);
        emit(NoInternetState());
      }

    }

    else {
      coaches = List<UserModel>.from(mainCubit.allCoaches.toList());
      viewCoaches = coaches.toList();
    }

  }

  void searchChangeEvent(String searchText) {

    isSearchedCoachesFound = true;

    List<UserModel> searchedCoaches = coaches.where((coach) =>
        coach.name.toLowerCase().contains(searchText.toLowerCase())).toList();


    if (searchText.isNotEmpty && searchedCoaches.isEmpty) {
      isSearchedCoachesFound = false;
    }

    else if (searchText.isNotEmpty && searchedCoaches.isNotEmpty) {
      viewCoaches = searchedCoaches.toList();
    }

    else { viewCoaches = coaches.toList(); }

    emit(SearchChangeState());
  }

}


