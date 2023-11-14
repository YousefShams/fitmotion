import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/model/daily_plan.dart';
import '../../model/monthly_plan.dart';
import '../../repository/user_repository.dart';
import 'states.dart';

class PlansCubit extends Cubit<PlansState> {
  final UserRepository _userRepo;
  PlansCubit(this._userRepo) : super(PlansInitialState());

  static PlansCubit get(context) => BlocProvider.of(context);


  //Variables
  List<MonthlyPlan> monthlyPlans = [];
  List<MonthlyPlan> savedMonthlyPlans = [];
  List<DailyPlan> savedDailyPlans = [];

  //EVENTS
  Future getPlans() async {
    monthlyPlans = await _userRepo.getAppMonthlyPlans();
    final user = _userRepo.getCurrentUserFromLocal();
    if(user!=null) {
      savedMonthlyPlans.addAll(user.savedMonthlyPlans);
      savedDailyPlans.addAll(user.savedDailyPlans);
      savedMonthlyPlans.sort((a,b)=> b.id.compareTo(a.id));
      savedDailyPlans.sort((a,b)=> b.id.compareTo(a.id));
    }
    emit(PlansSuccessState());
  }


  Future onDeleteSavedPlan(String planId, bool monthly) async {
    final user = _userRepo.getCurrentUserFromLocal();
    if(monthly) {
      savedMonthlyPlans.removeWhere((p) => p.id == planId);
      user?.setMonthlyPlans(savedMonthlyPlans.toList());
    }
    else {
      savedDailyPlans.removeWhere((p) => p.id == planId);
      user?.setDailyPlans(savedDailyPlans.toList());
    }
    if(user!=null) await _userRepo.saveCurrentUserInLocal(user.toDatabase());
    emit(PlansSuccessState());
  }
}