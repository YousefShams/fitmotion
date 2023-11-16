import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/model/community_plan.dart';
import 'package:onboarding/model/daily_plan.dart';
import 'package:onboarding/model/monthly_plan.dart';
import 'package:onboarding/model/user_model.dart';
import 'package:onboarding/shared/constants/app_strings.dart';
import 'package:onboarding/shared/services/utils.dart';
import '../../model/community_daily_plan.dart';
import '../../model/community_monthly_plan.dart';
import '../../repository/user_repository.dart';
import 'states.dart';

class CommunityCubit extends Cubit<CommunityState> {
  final UserRepository _userRepo;
  CommunityCubit(this._userRepo) : super(CommunityInitialState());

  static CommunityCubit get(context) => BlocProvider.of(context);


  //Variables
  bool isMonthly = true;
  List<CommunityMonthlyPlan> monthlyPlans = [];
  List<CommunityDailyPlan> dailyPlans = [];
  List<CommunityPlan> currentViewPlans = [];


  //EVENTS
  Future init() async {
    try {
      emit(CommunityLoadingState());
      final monthlyResult = await _userRepo.getCommunityMonthlyPlans();
      final dailyResults = await _userRepo.getCommunityDailyPlans();
      monthlyPlans = monthlyResult.toList();
      dailyPlans = dailyResults.toList();
      removeUserPlansFromView();
      emit(CommunityErrorState());
    }

    catch(e) {
      Utils.showToastMessage(AppStrings.connectionError);
      emit(CommunityErrorState());
    }
  }

  void onTogglePlanType(bool monthly) {
    isMonthly = monthly;
    currentViewPlans = (monthly) ? monthlyPlans.toList() : dailyPlans.toList();
    emit(CommunitySuccessState());
  }

  Future onLikeToggle(int index) async {
    try {
      emit(CommunityLoadingState());
      final user = _userRepo.getCurrentUserFromLocal();
      if(user!=null) {
        if(getIsLiked(index)) {
          await dislike(user, index);
        }
        else {
          await like(user, index);
        }
        emit(CommunitySuccessState());
      }
    }

    catch(e) {
      emit(CommunityErrorState());
    }
  }

  Future like(UserModel user, int index) async {
    if(isMonthly) {
      final plans = [...user.savedMonthlyPlans, currentViewPlans[index].plan as MonthlyPlan];
      user.setMonthlyPlans(plans);
    }
    else {
      final plans = [...user.savedDailyPlans, currentViewPlans[index].plan as DailyPlan];
      user.setDailyPlans(plans);
    }
    await _userRepo.saveCurrentUserInLocal(user.toDatabase());
  }

  Future dislike(UserModel user, int index) async {
    if(isMonthly) {
      final plans = user.savedMonthlyPlans;
      plans.removeWhere((p) => p.id == currentViewPlans[index].plan.id);
      user.setMonthlyPlans(plans);
    }
    else {
      final plans = user.savedDailyPlans;
      plans.removeWhere((p) => p.id == currentViewPlans[index].plan.id);
      user.setDailyPlans(plans);
    }
    await _userRepo.saveCurrentUserInLocal(user.toDatabase());
  }

  bool getIsLiked(int index) {
    final user = _userRepo.getCurrentUserFromLocal();
    if(user!=null) {
      return user.savedDailyPlans.where(
              (p) => p.id == currentViewPlans[index].plan.id).isNotEmpty ||
          user.savedMonthlyPlans.where(
                  (p) => p.id == currentViewPlans[index].plan.id).isNotEmpty;
    }
    return false;
  }

  void removeUserPlansFromView() {
    final user = _userRepo.getCurrentUserFromLocal();
    if(user!=null) {
      dailyPlans.removeWhere((e) => e.userId == user.id);
      monthlyPlans.removeWhere((e) => e.userId == user.id);
      currentViewPlans= (isMonthly) ? monthlyPlans.toList() : dailyPlans.toList();
    }
  }
}