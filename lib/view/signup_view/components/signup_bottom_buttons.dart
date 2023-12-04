import 'package:flutter/material.dart';
import 'package:onboarding/view/signup_view/components/signup_agree.dart';
import 'package:onboarding/view_model/signup_view_model/signup_cubit.dart';
import 'package:onboarding/view_model/signup_view_model/signup_states.dart';

class SignupBottomButtons extends StatelessWidget {
  final SignupCubit cubit;
  final SignupState state;
  const SignupBottomButtons({Key? key,
    required this.cubit, required this.state}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Column(
        children: [
          AnimatedCrossFade(
            duration: const Duration(seconds: 1),
            crossFadeState: cubit.currentPage == cubit.maxPageIndex ? CrossFadeState.showFirst : CrossFadeState.showSecond,
            firstChild: const SignupPoliciesAgree(),
            secondChild: const SizedBox(width: double.maxFinite),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedCrossFade(
                duration: const Duration(seconds: 1),
                crossFadeState: cubit.currentPage != 0 ? CrossFadeState.showFirst : CrossFadeState.showSecond,
                secondChild: const SizedBox(width: 55),
                firstChild: FloatingActionButton(
                  onPressed: () { cubit.onPageChange(false,context); },
                  elevation: 0,
                  child: const Icon(Icons.arrow_back_ios_rounded, color: Colors.white,),
                ),
              ),
              const Spacer(),
              FloatingActionButton(
                onPressed: state is ImageUploadLoadingState
                    ? null :() { cubit.onPageChange(true,context);},
                elevation: 0,
                backgroundColor: state is ImageUploadLoadingState
                    ? Colors.grey : null,
                child: Icon(
                    (cubit.currentPage==cubit.maxPageIndex)
                        ? Icons.check_rounded
                        : Icons.arrow_forward_ios_rounded,
                    color: Colors.white
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
