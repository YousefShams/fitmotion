import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/model/daily_plan.dart';
import '../../model/monthly_plan.dart';
import '../../model/plan.dart';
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
    emit(PlansLoadingState());
    monthlyPlans = await _userRepo.getAppMonthlyPlans();
    final user = _userRepo.getCurrentUserFromLocal();

    if(user!=null) {
      savedMonthlyPlans = user.savedMonthlyPlans.toList();
      savedDailyPlans = user.savedDailyPlans.toList();
      savedMonthlyPlans.sort((a,b)=> b.id.compareTo(a.id));
      savedDailyPlans.sort((a,b)=> b.id.compareTo(a.id));
    }

    emit(PlansSuccessState());
  }


  Future onDeleteSavedPlan(Plan plan, bool monthly) async {
    emit(PlansLoadingState());
    try {
      final user = _userRepo.getCurrentUserFromLocal();

      if(monthly) {
        savedMonthlyPlans.removeWhere((p) => p.id == plan.id);
        user?.setMonthlyPlans(savedMonthlyPlans.toList());
      }
      else {
        savedDailyPlans.removeWhere((p) => p.id == plan.id);
        user?.setDailyPlans(savedDailyPlans.toList());
      }

      if(user!=null) {
        await _userRepo.saveCurrentUserInLocal(user.toDatabase());
        await _userRepo.deletePlanRemote(plan, user.id);
      }
      emit(PlansSuccessState());
    }

    catch(e) {
      emit(PlansErrorState());
    }
  }
}