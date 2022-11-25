import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../../../shared/styles/AppStyles.dart';
import '../../../view_model/signup_view_model/signup_cubit.dart';

class SignupPhoneField extends StatelessWidget {
  final SignupCubit cubit;
  const SignupPhoneField(this.cubit, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0,0,0,25),
      child: Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                    color: AppStyles.primaryColor.withOpacity(0.39),
                    offset: const Offset(0, 4),
                    blurRadius: 10
                )
              ]
          ),
          child: IntlPhoneField(
            controller: cubit.phoneController,
            showCountryFlag: false,
            decoration: InputDecoration(
              hintText: "Phone Number",
              labelStyle: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 13
              ),
              prefixIcon: const Icon(Icons.phone_rounded),
              border: const OutlineInputBorder(
                  borderSide: BorderSide.none
              ),
            ),
            initialCountryCode: "EG",
            textInputAction: TextInputAction.next,
            style: TextStyle(
                color: Colors.grey[600],
                fontSize: 13
            ),
            dropdownTextStyle: TextStyle(
                color: Colors.grey[600],
                fontSize: 13
            ),
            dropdownIcon: const Icon(Icons.arrow_drop_down_rounded),
            onChanged: (phone) {
              cubit.phoneChangeEvent(phone.completeNumber);
            },
          )
      ),
    );
  }
}
