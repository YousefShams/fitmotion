import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/home/controller/states.dart';

class HomeCubit extends Cubit<HomeState> {

  HomeCubit() : super(HomeInitialState());

  static HomeCubit get(context) => BlocProvider.of(context);



  // STATE VARIABLES


  // EVENTS
}