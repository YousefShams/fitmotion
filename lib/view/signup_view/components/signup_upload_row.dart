import 'package:flutter/material.dart';
import 'package:onboarding/view/signup_view/components/signup_upload_button.dart';
import '../../../shared/constants/assets_data.dart';
import '../../../view_model/signup_view_model/signup_cubit.dart';

class SignupUploadImageRow extends StatelessWidget {

  final SignupCubit cubit;
  const SignupUploadImageRow(this.cubit, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 35.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SignupUploadImageButton(cubit.uploadProfilePhotoEvent),
          const Spacer(),
          Visibility(
            visible: !cubit.imageLoading,
            replacement: const CircularProgressIndicator(),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: (cubit.imgUrl == null) ? Image.asset(
                AssetsData.profileImageUrls[cubit.gender]["small"],
                alignment: Alignment.topCenter,
                width: 40,
                height:40,
                fit: BoxFit.cover,
              )
              : Image.network(cubit.imgUrl.toString() , height: 40,),
            ),
          ),
          const SizedBox(width: 40)
        ],
      ),
    );
  }
}
