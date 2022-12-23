import 'package:flutter/material.dart';
import 'package:onboarding/shared/styles/AppStyles.dart';

class UserInformation extends StatelessWidget {
  
  const UserInformation({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children:[
            Stack(
              alignment: AlignmentDirectional.bottomEnd,
              children: const [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage('https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_960_720.png'),
                ),
                CircleAvatar(
                  backgroundColor: Colors.transparent,
                  radius: 15,
                  child: Icon(Icons.camera_alt_outlined,
                    size: 30,
                  ),
                ),
              ],
            )
          ]
        ),
        const SizedBox(width: 50,),
        Text('John Doe',
        style: AppStyles.titleStyle(),
        )
      ],
    );


  }
}
