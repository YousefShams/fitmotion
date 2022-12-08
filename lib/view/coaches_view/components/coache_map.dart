import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:onboarding/model/user_model.dart';
import 'package:onboarding/view_model/coaches_view_model/coaches_cubit.dart';
import 'package:onboarding/view_model/signup_view_model/signup_cubit.dart';

class CoachMap extends StatefulWidget {
  final LatLng coachLocation;
  const CoachMap({Key? key, required this.coachLocation}) : super(key: key);

  @override
  State<CoachMap> createState() => _CoachMapState();
}

class _CoachMapState extends State<CoachMap> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Workplace Location", style: TextStyle(color: Colors.black))),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(target: widget.coachLocation, zoom: 15),
            markers: {Marker(
              markerId: const MarkerId("pos"),
              position:  widget.coachLocation,
              icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
            )},
          ),
          Align(
              alignment: const Alignment(0, 0.9),
              child: FloatingActionButton(
                onPressed: (){ Navigator.pop(context); },
                child: const Icon(Icons.check_rounded),)
          )
        ],
      ),
    );
  }
}

