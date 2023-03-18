// ignore_for_file: non_constant_identifier_names
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/data/network/remote_api.dart';
import 'package:onboarding/repository/coaches_repository.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import '../../data/local/local_api.dart';
import '../../data/response/api_response_model.dart';
import '../../data/response/response_status.dart';
import '../../model/user_model.dart';
import '../../repository/user_repository.dart';
import '../../shared/services/utils.dart';
import '../main_view_model/main_cubit.dart';
import 'coaches_states.dart';

class CoachesCubit extends Cubit<CoachesStates> {

  CoachesCubit() : super(CoachesInitialState());

  static CoachesCubit get(context) => BlocProvider.of(context);

  //STATES
  ApiResponse<List<UserModel>> coaches = ApiResponse.loading();

  List<UserModel> viewCoaches = [];

  bool isSearchedCoachesFound = true;

  final coachesRepo = CoachesRepository(RemoteApi());

  final userRepo = UserRepository(LocalApi(), RemoteApi());

  //EVENTS
  Future GetCoachesData (MainCubit mainCubit, {refresh = false}) async {
    if(mainCubit.allCoaches.isEmpty || refresh) {

      emit(CoachesLoadingState());


      final user = await userRepo.getCurrentUserFromLocal();

      coachesRepo.getAllCoaches().then((value) {

        coaches = ApiResponse<List<UserModel>>.success(data: coachesRepo.formatCoaches(value, user));
        viewCoaches = coaches.data!.toList();
        mainCubit.SetCoaches(coaches.data!);
        emit(CoachesSuccessState());

      }).onError((error, _) {

        Utils.showToastMessage(AppStrings.connectionError);
        coaches = ApiResponse<List<UserModel>>.error(message: error.toString());
        emit(CoachesErrorState());

      });

    }

    else {
      coaches = ApiResponse<List<UserModel>>.success(data:List<UserModel>.from(mainCubit.allCoaches.toList()));
      viewCoaches = coaches.data!.toList();
    }

  }


  void searchChangeEvent(String searchText) {
    if(coaches.status == ResponseStatus.success) {
      isSearchedCoachesFound = true;

      List<UserModel> searchedCoaches = coaches.data!.where((coach) =>
          coach.name.toLowerCase().contains(searchText.toLowerCase())).toList();


      if (searchText.isNotEmpty && searchedCoaches.isEmpty) {
        isSearchedCoachesFound = false;
      }

      else if (searchText.isNotEmpty && searchedCoaches.isNotEmpty) {
        viewCoaches = searchedCoaches.toList();
      }

      else { viewCoaches = coaches.data!.toList(); }

      emit(SearchChangeState());
    }
  }

}


