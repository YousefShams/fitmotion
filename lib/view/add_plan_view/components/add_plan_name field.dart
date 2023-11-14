// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../shared/components/default_text_field.dart';
import '../../../shared/constants/app_strings.dart';

class AddPlanNameField extends StatelessWidget {
  final TextEditingController controller;
  const AddPlanNameField({
    super.key, required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: DefaultTextField(
          hint: AppStrings.planName,
          icon: FontAwesomeIcons.dumbbell,
          controller: controller,
          pattern: RegExp(r".+"),
          errorMessage: AppStrings.planNameError,
          autoValidate: false
      ),
    );
  }
}
