import 'dart:io';

import 'package:flutter/material.dart';
import 'package:onboarding/view/profile_view/profile_page_components/upper_profile_page.dart';
import '../../../../shared/components/icon_button.dart';
import '../../../../shared/styles/app_styles.dart';


double width = 10;
double height=10;

class EditProfileImage extends StatelessWidget {
  final String imgUrl;
  final Function onPressedCamera;
  final Function onPressedGallery;
  final VoidCallback onDelete;
  final File? imgPickedFile;
  const EditProfileImage({Key? key, required this.imgUrl, required this.onPressedCamera, required this.onPressedGallery, required this.onDelete, this.imgPickedFile}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Center(
      child: Stack(
        children: [
          ProfileImage(imgUrl: imgUrl, imgFile: imgPickedFile,),
          Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppStyles.primaryColorDarker,


                  borderRadius: BorderRadius.circular(30),
                ),
                
                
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
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              //SizedBox(width: width,),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  GestureDetector(
                                      onTap:(){ },
                                      child: IconButtonWidget(onPressed: (){
                                        Navigator.pop(context);
                                        onPressedCamera();
                                      }, icon: Icons.camera_alt,size: 30)),
                                  SizedBox(height: height,),
                                  const Text('Camera',
                                    style: TextStyle(
                                      fontSize: 15,),
                                  ),
                                ],
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButtonWidget(onPressed: (){
                                    Navigator.pop(context);
                                    onPressedGallery();
                                  },
                                  icon: Icons.photo),
                                  SizedBox(height: height,),
                                  const Text('Gallery',
                                    style: TextStyle(
                                      fontSize: 15,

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
                  iconSize: 25,
                  icon: const Icon(Icons.camera_alt),
                  color: Colors.white,),
              )
          )
        ],
      ),
    );

  }
}
