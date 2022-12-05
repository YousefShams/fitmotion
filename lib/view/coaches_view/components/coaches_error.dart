import 'package:flutter/material.dart';
import '../../../shared/styles/AppStyles.dart';

class CoachesError extends StatelessWidget {
  final String? error;
  const CoachesError(this.error, {
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return (error != null) ?
    Text( error.toString(), style: AppStyles.titleStyle(color: Colors.red),) :
    const SizedBox(width: 0, height: 0,);
  }
}