import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';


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

