import 'package:flutter/material.dart';
import 'branding_image.dart';


// ignore: non_constant_identifier_names
AppBar FitkitAppBar () => AppBar(
  title: const BrandingImage(),
  shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(24),
        bottomRight: Radius.circular(24),
      )
  ),
  toolbarHeight: 65,
);

// ignore: non_constant_identifier_names
AppBar FitkitAppBarWithBack (context, {backRoute}) => AppBar(
  leading: IconButton(
    padding: EdgeInsets.zero,
    icon: const Icon(Icons.arrow_left_rounded, color: Colors.black, size: 55),
    onPressed: (){
      if(backRoute != null) {
        Navigator.pushReplacementNamed(context, backRoute);
      }
      else {
        Navigator.pop(context);
      }
    }
    ),
  title: const BrandingImage(),
  shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(24),
        bottomRight: Radius.circular(24),
      )
  ),
  toolbarHeight: 65,
);