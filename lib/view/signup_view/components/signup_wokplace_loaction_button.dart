import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:onboarding/shared/components/default_button.dart';
import 'package:onboarding/view/signup_view/components/signup_map_screen.dart';

class SignupLocationButton extends StatelessWidget {
  final String userType;
  final LatLng location;
  final BuildContext mainContext;
  final VoidCallback changeViewEvent;
  const SignupLocationButton({Key? key, required this.mainContext, required this.userType, required this.changeViewEvent, required this.location}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: userType != "trainee",
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Align(
              alignment: Alignment.topLeft,
              child: DefaultButton(
                text: "Workplace Location",
                onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (_)=>SignupMap(mainContext)));},
                size: 10,
                elevation: 0,),
            ),
          ),
          const Spacer(),
          (location.longitude != 0) ?
          const Icon(Icons.check_rounded, color: Colors.lightGreen,) :
          const Icon(Icons.cancel_outlined, color: Colors.red,),
          const SizedBox(width: 45,)
        ],
      ),
    );
  }
}
