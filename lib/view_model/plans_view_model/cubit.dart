import 'package:flutter_bloc/flutter_bloc.dart';
import '../../model/monthly_plan.dart';
import '../../repository/user_repository.dart';
import 'states.dart';

class PlansCubit extends Cubit<PlansState> {
  final UserRepository _userRepo;
  PlansCubit(this._userRepo) : super(PlansInitialState());

  static PlansCubit get(context) => BlocProvider.of(context);


  //Variables
  List<MonthlyPlan> monthlyPlans = [];

  //EVENTS
  Future getPlans() async {
    monthlyPlans = await _userRepo.getMonthlyPlans();
    emit(PlansSuccessState());
  }
}