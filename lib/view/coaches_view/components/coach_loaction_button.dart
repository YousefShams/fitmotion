// ignore_for_file: non_constant_identifier_names
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../shared/styles/AppStyles.dart';
import 'coache_map.dart';


class CoachLocationButton extends StatelessWidget {
  final LatLng location;
  const CoachLocationButton(this.location,
      {Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      backgroundColor: AppStyles.primaryColor,
      onPressed: (){
        Navigator.push(context,
          MaterialPageRoute(builder: (_) => CoachMap(coachLocation: location,))
        );
      },
      mini: true,
      child: const Icon(Icons.location_on_rounded, color: Colors.white,),
    );
  }
}
