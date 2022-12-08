import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:onboarding/view_model/signup_view_model/signup_cubit.dart';

class SignupMap extends StatefulWidget {
  final BuildContext mainContext;
  const SignupMap(this.mainContext, {Key? key}) : super(key: key);

  @override
  State<SignupMap> createState() => _SignupMapState();
}

class _SignupMapState extends State<SignupMap> {

  @override
  Widget build(BuildContext context) {
    var cubit = SignupCubit.get(widget.mainContext);
    var location = cubit.location;
    return Scaffold(
      appBar: AppBar(title: const Text("Workplace Location", style: TextStyle(color: Colors.black))),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(target: location, zoom: 0),
            markers: {Marker(
              markerId: const MarkerId("pos"),
              position: location,
              icon: BitmapDescriptor.defaultMarker,
            )},
            onTap: (newLocation) {cubit.locationChangeEvent(newLocation); setState((){});},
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

