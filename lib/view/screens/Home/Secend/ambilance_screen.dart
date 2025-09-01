import 'dart:async';

import 'package:flutter/material.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AmbilanceScreen extends StatelessWidget {
  const AmbilanceScreen({super.key});

  @override
  Widget build(BuildContext context) {//continue later https://www.youtube.com/watch?v=B9hsWOCXb_o&ab_channel=TheFlutterWay
    final Completer<GoogleMapController> _controller = Completer();
    const LatLng sourceLocation = LatLng(37.33500926, -122.03272188);
    const LatLng destination = LatLng(37.33429383, -122.06600055);
    return Scaffold(
      appBar: AppbarWithName(name: "Ambilance"),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: sourceLocation,
          zoom: 14.5,
        ),
      ),
    );
  }
}
