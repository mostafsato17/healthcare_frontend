import 'dart:async';

import 'package:flutter/material.dart';
import 'package:good_will/Core/Shared/appbar_with_name.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Test2 extends StatefulWidget {
  const Test2({super.key});

  @override
  State<Test2> createState() => _Test2State();
}

class _Test2State extends State<Test2> {
  final Completer<GoogleMapController> _controller = Completer();
  static const LatLng sourceLocation = LatLng(37.33500926, -122.03272188);
  static const LatLng destination = LatLng(37.33429383, -122.06600055);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWithName(name: "Test"),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: sourceLocation,
          zoom: 14.5,
        ),
      ),
    );
  }
}
