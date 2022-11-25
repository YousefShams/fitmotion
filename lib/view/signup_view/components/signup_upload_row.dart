import 'package:flutter/material.dart';
import 'package:onboarding/view/signup_view/components/signup_upload_button.dart';
import '../../../shared/constants/assets_data.dart';
import '../../../view_model/signup_view_model/signup_cubit.dart';

class SignupUploadImageRow extends StatelessWidget {

  final SignupCubit cubit;
  const SignupUploadImageRow(this.cubit, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SignupUploadImageButton(cubit.uploadProfilePhotoEvent),
        const Spacer(),
        //(cubit.imgUrl != "") ?
        //ClipRRect(
        //   borderRadius: BorderRadius.circular(7),
        //   child: Image.file(
        //     File(cubit.imgUrl.toString()),
        //     width: 40,
        //     height:40,
        //   ),
        // ) :
        ClipRRect(
          borderRadius: BorderRadius.circular(3),
          child: Image.asset(
            AssetsData.profileImageUrls[cubit.gender]["small"],
            width: 40,
            height:40,
          ),

        ),
        const SizedBox(width: 40)
      ],
    );
  }
}
