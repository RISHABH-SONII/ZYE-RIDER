import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:zye_rides/core/constants/app_images.dart';

const String apiKey = 'AIzaSyDzA9_RcfwxQt1QDX5YkN1YT96O1HEucKo';

List<BitmapDescriptor> markerss = [];
String? mapStyle;
List<String> stops = [
  'Old Sawmill',
  'Seveehill Dr',
  'Trep Road',
  'Old Sawmill',
  'Seveehill Dr',
];

/*const CameraPosition kGooglePlex = CameraPosition(
  target: LatLng(37.42796133580664, -122.085749655962),
  zoom: 14.4746,
);*/

class MapUtils {
  static getMarkerPic() async {
    markerss.add(await createBitmapDescriptorFromImage(AppImages.deliveryMan, ''));
    // markerss.add(await createBitmapDescriptorFromImage(AppImages.mapPin, ''));
  }

  static Future<BitmapDescriptor> createBitmapDescriptorFromImage(
      String imagee, String alphabet) async {
    ui.PictureRecorder recorder = ui.PictureRecorder();
    Canvas c = Canvas(recorder);

    double imageWidth = 70;
    double imageHeight = 70;

    ui.Image myImage = await load(imagee);
    paintImage(
        canvas: c, // c is the Canvas object in above code examples.
        image: myImage,
        rect: Rect.fromLTWH(0, 0, imageWidth, imageHeight * 1.1));

    TextPainter textPainter = TextPainter(
        text: TextSpan(
            style: const TextStyle(
              color: Colors.white,
              fontSize: 40.0,
              fontWeight: FontWeight.w600,
            ),
            text: alphabet),
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr);

    textPainter.layout();

    textPainter.paint(c, const Offset(20, 6));

    final picture = recorder.endRecording();
    final image = await picture.toImage(110, 110);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);

    return BitmapDescriptor.bytes(bytes!.buffer.asUint8List());
  }

  static Future<ui.Image> load(String asset) async {
    ByteData data = await rootBundle.load(asset);
    ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
    ui.FrameInfo fi = await codec.getNextFrame();
    return fi.image;
  }
}

class LocationMap extends StatefulWidget {
  const LocationMap({super.key});

  @override
  State<LocationMap> createState() => _LocationMapState();
}

class _LocationMapState extends State<LocationMap> {
  late GoogleMapController mapController;
  LatLng? _currentLocation;
  CameraPosition? _initialCameraPosition;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
    MapUtils.getMarkerPic(); // Initialize markers here
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    Position position = await Geolocator.getCurrentPosition();

    setState(() {
      _currentLocation = LatLng(position.latitude, position.longitude);
      _initialCameraPosition = CameraPosition(
        target: _currentLocation!,
        zoom: 14.4746,
      );
    });
  }

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
    if (_initialCameraPosition != null) {
      mapController.animateCamera(CameraUpdate.newCameraPosition(_initialCameraPosition!));
    }
  }

  @override
  Widget build(BuildContext context) {
    return _initialCameraPosition == null
        ? const Center(child: CircularProgressIndicator())
        : GoogleMap(
      onMapCreated: _onMapCreated,
      initialCameraPosition: _initialCameraPosition!,
      myLocationEnabled: true,
      myLocationButtonEnabled: true,
      markers: {
        if (_currentLocation != null)
          Marker(
            markerId: const MarkerId('currentLocation'),
            position: _currentLocation!,
            icon: markerss.isNotEmpty ? markerss[0] : BitmapDescriptor.defaultMarker,
          ),
        // Add other markers using markerss[1], markerss[2], etc.
        // Example:
        // Marker(
        //   markerId: MarkerId('stop1'),
        //   position: LatLng(someLatitude, someLongitude),
        //   icon: markerss.isNotEmpty ? markerss[1] : BitmapDescriptor.defaultMarker,
        // ),
      },
    );
  }
}
