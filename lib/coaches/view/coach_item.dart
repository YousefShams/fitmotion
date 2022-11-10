import 'package:flutter/material.dart';
import 'package:onboarding/shared/components/app_components.dart';
import 'package:onboarding/shared/constants/app_consts.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

class CoachItem extends StatelessWidget {
  const CoachItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: AppStyles.primaryColor,
              width: 4
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: AppStyles.boxShadow()
          ),
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: Image.asset("${AppConsts.imagesPath}female-large.jpg", height: 80,),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: const[
                          Text(
                            "Sarah Doe",
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.w700
                            ),
                          ),
                          Text(
                            "Physical Therapist",
                            style: TextStyle(
                                fontSize: 12,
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
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 15,),
                const Divider( color: AppStyles.primaryColorDarker, thickness: 2,),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20,2,20,0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      FloatingActionButton(
                        backgroundColor: AppStyles.primaryColor,
                        onPressed: (){},
                        mini: true,
                        child: const Icon(Icons.whatsapp, color: Colors.white,),
                      ),
                      const Spacer(),
                      FloatingActionButton(
                        backgroundColor: AppStyles.primaryColor,
                        onPressed: (){},
                        mini: true,
                        child: const Icon(Icons.phone_rounded, color: Colors.white,),
                      ),
                      const Spacer(),
                      FloatingActionButton(
                        backgroundColor: AppStyles.primaryColor,
                        onPressed: (){},
                        mini: true,
                        child: const Icon(Icons.email_rounded, color: Colors.white,),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
  }
}
