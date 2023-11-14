import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/data/local/local_api.dart';
import '../../../view_model/rest_view_model/rest_cubit.dart';
import '../../../view_model/rest_view_model/rest_states.dart';


class RestBloc extends StatelessWidget {
  final Function(RestCubit cubit) builder;
  const RestBloc({Key? key, required this.builder}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RestCubit(LocalApi())..init()
        ..speakPoseDetails()..startCounter(context),
      child: BlocBuilder<RestCubit,RestState>(
        builder: (context, state) {
         RestCubit cubit = RestCubit.get(context);
         return (state is RestLoadingState)
             ? const SizedBox.shrink()
             : builder(cubit);
        }
      ),
    );
  }
}
