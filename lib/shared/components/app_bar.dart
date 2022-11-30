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