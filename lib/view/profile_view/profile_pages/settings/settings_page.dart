// ignore_for_file: file_names
import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/app_bar.dart';
import 'package:onboarding/shared/constants/general_constants.dart';
import 'package:onboarding/shared/routes/app_routes.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import 'package:onboarding/view/profile_view/profile_pages/settings/components/setting_title.dart';
import 'package:onboarding/view/profile_view/profile_pages/settings/components/settings_bloc.dart';
import 'package:onboarding/view/profile_view/profile_pages/settings/components/settings_item.dart';
import 'package:onboarding/view/profile_view/profile_pages/settings/components/settings_subtitle.dart';
import 'components/setting_save_button.dart';
import 'components/setting_time_edit.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage ({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SettingsBloc(
      builder: (cubit) =>
          Scaffold(
            appBar: FitkitAppBarWithBack(context),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SettingsTitle(),
                  const SettingSubtitle(subtitle: "Workout"),
                  SettingsItem(
                      iconData: Icons.coffee,
                      text: "Rest time",
                      onTap: (){},
                      child:
                      SettingsTimeEdit(
                        seconds: cubit.restTime,
                        onAdd: (){cubit.updateRestSeconds(isAdd: true);},
                        onMinus: (){cubit.updateRestSeconds(isAdd: false);},
                      )
                  ),
                  SettingsItem(
                      iconData: Icons.timelapse,
                      text: "Countdown time",
                      onTap: (){},
                      child: SettingsTimeEdit(
                        seconds: cubit.countdownTime,
                        onAdd: (){cubit.updateCountdownTime(isAdd: true);},
                        onMinus: (){cubit.updateCountdownTime(isAdd: false);},
                      )
                  ),
                  const SettingSubtitle(subtitle: "Camera"),
                  SettingsItem(
                    iconData: Icons.camera,
                    text: "Camera Quality",
                    onTap: (){},
                    child: SizedBox(width: 120, child: Slider(value: cubit.cameraQuality.toDouble(), divisions: 2, label: cubit.labels[cubit.cameraQuality], min: 1, max: 3, onChanged: cubit.updateCameraQuality)),
                  ),
                  const SettingSubtitle(subtitle: "Coach Voice"),
                  SettingsItem(
                    iconData: Icons.record_voice_over_rounded,
                    text: "Change the coach voice",
                    onTap: (){ Navigator.pushNamed(context, AppRoutes.settingTtsRoute); },
                  ),
                  const SettingSubtitle(subtitle: "Notifications"),
                  SettingsItem(
                    iconData: Icons.access_time_filled_rounded,
                    text: "Daily Reminder Time",
                    onTap: () async { cubit.updateReminderTime(context); },
                  ),
                  SettingsItem(
                      iconData: Icons.notifications_active_rounded,
                      text: "Allow Notifications",
                      onTap: (){},
                      child: Switch(value: cubit.allowNotifications, onChanged: cubit.toggleNotification, activeColor: AppStyles.primaryColorDarker,)
                  ),
                  const SettingSubtitle(subtitle: "Support Us"),
                  SettingsItem(
                    iconData: Icons.email,
                    text: "Feedback",
                    onTap: (){cubit.launchExternal("mailto:${GeneralConstants.developerMail}");},
                  ),
                  const SizedBox(height: 70)
                ],
              ),
            ),
            bottomNavigationBar: SettingsSaveButton(onSave: (){cubit.onSave(context);},),
          )
    );
  }
}
