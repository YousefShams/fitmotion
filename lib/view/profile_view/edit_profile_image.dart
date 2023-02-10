import 'package:flutter/material.dart';
import 'package:onboarding/view/profile_view/profile_page_components/upper_profile_page.dart';

import '../../shared/components/icon_button.dart';

double width = 10;
double height=10;

class EditProfileImage extends StatelessWidget {
  const EditProfileImage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return
        Center(
          child: Stack(
              children: [
                const  buildProfileImage(),
                Positioned(
                    bottom: 0,
                    right: 0,
                    child: IconButton(
                      onPressed: ()
                      {
                        showModalBottomSheet(context: context,shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))), builder: (BuildContext context)
                        {
                          
                          return Container(
                            color: Colors.transparent,
                            child: Container(
                              decoration: BoxDecoration(color: Theme.of(context).canvasColor,
                              borderRadius: const BorderRadius.only(
                                topLeft:  Radius.circular(30),
                                topRight: Radius.circular(30),
                              ),
                              ),
                              height: 200,
                              child:Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  //SizedBox(width: width,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      IconButtonWidget(onPressed: () {  }, icon: Icons.camera_alt,size: 30),
                                      SizedBox(height: height,),
                                      const Text('Camera',
                                        style: TextStyle(
                                          fontSize: 20,

                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(width: 40,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      IconButtonWidget(onPressed: (){}, icon: Icons.photo),
                                      SizedBox(height: height,),
                                   const Text('Gallery',
                                        style: TextStyle(
                                          fontSize: 20,

                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(width: 40,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                     IconButtonWidget(onPressed: () {  }, icon: Icons.delete,),
                                      SizedBox(height: height,),
                                      const   Text('Delete',
                                        style: TextStyle(
                                          fontSize: 20,

                                        ),
                                      ),
                                    ],
                                  ),
                                  //SizedBox(width: width,),

                                ],
                              ),


                            ),
                          );
                        });
                      }, 
                      iconSize: 30,
                      icon: const Icon(Icons.camera_alt),
                      color: Colors.greenAccent,))

              ],
            ),
        );

  }
}
