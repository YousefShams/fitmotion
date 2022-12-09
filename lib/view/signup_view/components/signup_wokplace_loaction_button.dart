import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:onboarding/shared/components/default_button.dart';
import 'package:onboarding/view/signup_view/components/signup_map_screen.dart';
import 'package:onboarding/view_model/signup_view_model/signup_cubit.dart';

class SignupLocationButton extends StatelessWidget {
  final BuildContext mainContext;
  const SignupLocationButton(this.mainContext, {Key? key,}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SignupCubit cubit = SignupCubit.get(context);
    return Visibility(
      visible: cubit.type != "trainee",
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
          (cubit.location.longitude != 0) ?
          const Icon(Icons.check_rounded, color: Colors.lightGreen,) :
          const Icon(Icons.cancel_outlined, color: Colors.red,),
          const SizedBox(width: 45,)
        ],
      ),
    );
  }
}
