import 'package:flutter_bloc/flutter_bloc.dart';
import 'default_states.dart';

class DefaultCubit extends Cubit<DefaultState> {

  DefaultCubit() : super(DefaultInitialState());

  static DefaultCubit get(context) => BlocProvider.of(context);


//Variables


  //EVENTS
}