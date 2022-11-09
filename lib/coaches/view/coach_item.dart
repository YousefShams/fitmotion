import 'package:flutter/material.dart';
import 'package:onboarding/shared/constants/app_consts.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

class CoachItem extends StatelessWidget {
  const CoachItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Spacer(),
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: AppStyles.primaryColor,
              width: 4
            ),
            borderRadius: BorderRadius.circular(14)
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: Image.asset("${AppConsts.imagesPath}female-large.jpg", height: 80,),
                    ),

                    const SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: const[
                        Text(
                          "Sarah Doe",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w700
                          ),
                        ),
                        Text(
                          "Phsyical Therapist",
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500
                          ),
                        ),
                        Text(
                          "Cairo",
                          style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w300
                          ),
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 15,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FloatingActionButton(
                      backgroundColor: AppStyles.primaryColor,
                      onPressed: (){},
                      mini: true,
                      child: const Icon(Icons.whatsapp, color: Colors.white,),
                    ),
                    const SizedBox(width: 20,),
                    FloatingActionButton(
                      backgroundColor: AppStyles.primaryColor,
                      onPressed: (){},
                      mini: true,
                      child: const Icon(Icons.phone_rounded, color: Colors.white,),
                    ),
                    const SizedBox(width: 20,),
                    FloatingActionButton(
                      backgroundColor: AppStyles.primaryColor,
                      onPressed: (){},
                      mini: true,
                      child: const Icon(Icons.email_rounded, color: Colors.white,),
                    ),
                  ],
                )
            ],
          ),
        ),
        const Spacer()
      ],
    );
  }
}
