import 'package:flutter/material.dart';
import 'package:fitmotion/shared/components/default_button.dart';
import 'package:fitmotion/view/signup_view/components/signup_agree.dart';
import 'package:fitmotion/view_model/signup_view_model/signup_cubit.dart';
import 'package:fitmotion/view_model/signup_view_model/signup_states.dart';


class SignupBottomButtons extends StatelessWidget {
  final SignupCubit cubit;
  final SignupState state;
  const SignupBottomButtons({Key? key,
    required this.cubit, required this.state}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 10),
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 600),
            firstCurve: Curves.easeInOut,
            secondCurve: Curves.easeInOut,
            crossFadeState: cubit.currentPage == cubit.maxPageIndex
                ? CrossFadeState.showFirst : CrossFadeState.showSecond,
            firstChild: const SignupPoliciesAgree(),
            secondChild: const SizedBox(width: double.maxFinite),
          ),
          DefaultButton(
            expanded: true,
            size: 20,
            onPressed: (state is ImageUploadLoadingState)
                ? null : () {
              FocusScope.of(context).requestFocus(FocusNode());
              cubit.onPageChange(true,context);},
            elevation: 0,
            color: state is ImageUploadLoadingState ? Colors.grey : null,
            text: cubit.maxPageIndex==cubit.currentPage ? 'Prepare My Plans' : 'Next',
          ),
          const SizedBox(height: 20)
        ],
      ),
    );
  }
}
