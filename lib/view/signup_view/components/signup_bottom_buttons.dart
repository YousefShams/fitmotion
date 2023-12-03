import 'package:flutter/material.dart';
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
      padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Visibility(
            visible : cubit.currentPage != 0,
            child: FloatingActionButton(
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
    );
  }
}
