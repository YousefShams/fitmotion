// ignore_for_file: file_names
import 'package:fitmotion/view/profile_view/profile_pages/settings/components/settings_delete_account_dialog.dart';
import 'package:flutter/material.dart';
import 'package:fitmotion/shared/components/app_bar.dart';
import 'package:fitmotion/shared/constants/general_constants.dart';
import 'package:fitmotion/shared/routes/app_routes.dart';
import 'package:fitmotion/shared/styles/app_styles.dart';
import 'package:fitmotion/view/profile_view/profile_pages/settings/components/setting_title.dart';
import 'package:fitmotion/view/profile_view/profile_pages/settings/components/settings_bloc.dart';
import 'package:fitmotion/view/profile_view/profile_pages/settings/components/settings_item.dart';
import 'package:fitmotion/view/profile_view/profile_pages/settings/components/settings_subtitle.dart';
import 'components/setting_save_button.dart';
import 'components/setting_time_edit.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage ({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SettingsBloc(
      builder: (cubit) =>
          Scaffold(
            appBar: FitmotionAppBarWithBack(context),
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
                  SettingsItem(
                    iconData: Icons.camera,
                    text: "Detection Quality",
                    onTap: (){},
                    child: SizedBox(width: 120, child:
                    SliderTheme(
                      data: SliderThemeData(
                        trackHeight: 10,
                        valueIndicatorColor: Theme.of(context).scaffoldBackgroundColor,
                      ),
                      child: Slider(
                          value: cubit.cameraQuality.toDouble(),
                          divisions: 2, label: cubit.labels[cubit.cameraQuality],
                        inactiveColor: AppStyles.appBarShadowColor,
                        min: 1, max: 3, onChanged: cubit.updateCameraQuality,
                      ),
                    )
                    ),
                  ),
                  const SettingSubtitle(subtitle: "Coach Sound"),
                  SettingsItem(
                    iconData: Icons.record_voice_over_rounded,
                    text: "Coach voice settings",
                    onTap: (){ Navigator.pushNamed(context, AppRoutes.settingTtsRoute); },
                  ),
                  const SettingSubtitle(subtitle: "Music"),
                  SettingsItem(
                    iconData: Icons.music_note_rounded,
                    text: "Yoga volume",
                    onTap: (){},
                    child: SizedBox(
                      width: 150,
                      child: Slider(
                        value: cubit.yogaVolume,
                        label: "${cubit.yogaVolume*100.0}",
                        min: 0.0, max: 1.0, onChanged: cubit.updateYogaVolume,
                        inactiveColor: AppStyles.appBarShadowColor,
                        //activeColor: AppStyles.primaryColor.withOpacity(cubit.yogaVolume),
                      ),
                    ),
                  ),
                  SettingsItem(
                    iconData: Icons.music_note_outlined,
                    text: "Fitness volume",
                    onTap: (){},
                    child: SizedBox(
                      width: 150,
                      child: Slider(
                          value: cubit.fitnessVolume,
                          label: "${cubit.fitnessVolume*40.0}%",
                          min: 0.0, max: 0.4, onChanged: cubit.updateFitnessVolume,
                          inactiveColor: AppStyles.appBarShadowColor,
                        //activeColor: AppStyles.primaryColor.withOpacity(cubit.fitnessVolume),
                      ),
                    ),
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
                  const SettingSubtitle(subtitle: "Account Deletion", color: Colors.red),
                  SettingsItem(
                    iconData: Icons.delete_forever_rounded,
                    text: "Delete Account",
                    color:  Colors.red,
                    onTap: (){ showDeleteAccountDialog(context, cubit.deleteUserAccount); },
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
