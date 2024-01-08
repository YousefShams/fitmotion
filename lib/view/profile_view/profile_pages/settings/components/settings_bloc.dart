import 'package:fitmotion/data/network/remote_api.dart';
import 'package:fitmotion/repository/user_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitmotion/data/local/local_api.dart';
import 'package:fitmotion/shared/components/loading_screen.dart';

import '../../../../../view_model/settings_view_model/settings_cubit.dart';
import '../../../../../view_model/settings_view_model/settings_states.dart';


class SettingsBloc extends StatelessWidget {
  final Function(SettingsCubit cubit) builder;
  const SettingsBloc({Key? key, required this.builder}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SettingsCubit(LocalApi(),
          UserRepository(LocalApi(), RemoteApi()))..getLocalSettings(),
      child: BlocBuilder<SettingsCubit,SettingsState>(
        builder: (context, state) {
         SettingsCubit cubit = SettingsCubit.get(context);
         return (state is SettingsLoadingState) ?
             const LoadingScreen()
             :builder(cubit);
        }
      ),
    );
  }
}
