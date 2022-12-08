import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';
import '../../model/user_model.dart';
import 'components/coaches_buttons.dart';
import 'components/coaches_personal_data.dart';
import 'components/coaches_photo.dart';


// ignore: must_be_immutable
class CoachItem extends StatelessWidget {

  UserModel coach;

  CoachItem(this.coach,{Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: AppStyles.primaryColor,
              width: 1
            ),
            borderRadius: BorderRadius.circular(18),
            boxShadow: AppStyles.boxShadow()
          ),
          margin: const EdgeInsets.symmetric(horizontal: 20),
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CoachPhoto(coach.gender, coach.imgUrl),
                    const SizedBox(width: 15),
                    CoachPersonalData(coach.name, coach.type, coach.city),
                  ],
                ),
                const SizedBox(height: 15,),
                const Divider( color: AppStyles.primaryColorDarker, thickness: 2,),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20,2,20,0),
                  child: CoachButtons(mail: coach.email, phone: coach.phone, location: LatLng(coach.lat, coach.lng),)
                ),
            ],
          ),
        );
  }
}
