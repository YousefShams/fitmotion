import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onboarding/coaches/view/coach_item.dart';
import 'package:onboarding/shared/components/app_components.dart';
import 'package:onboarding/shared/constants/app_consts.dart';
import 'components/coaches_compnents.dart';



class CoachesScreen extends StatelessWidget {
  const CoachesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppComponents.fitkitAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Find your coach",
                style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                child: ListView.separated(
                    physics: const NeverScrollableScrollPhysics() ,
                    shrinkWrap: true,
                    itemBuilder: (context, index) => CoachItem(),
                    separatorBuilder: (context, index) => const SizedBox(height: 15),
                    itemCount: 3
                ),
              ),
            ],
          ),
        )
      ),
    );
  }

}