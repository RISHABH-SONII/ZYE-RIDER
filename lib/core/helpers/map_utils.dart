import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:zye_rides/core/config/app_config.dart';

class MapUtils {
  static Future<RouteResult> buildRoutePolyline(
      LatLng start,
      LatLng end,
      bool isPicked,
      ) async
  {
    const apiKey = AppConfig.googleMapsApiKey;

    print("Pickup LatLng :- ${start.latitude}, ${start.longitude}");
    print("Dropoff LatLng :- ${end.latitude}, ${end.longitude}");

    const url = "https://routes.googleapis.com/directions/v2:computeRoutes";

    final body = {
      "origin": {
        "location": {
          "latLng": {
            "latitude": start.latitude,
            "longitude": start.longitude
          }
        }
      },
      "destination": {
        "location": {
          "latLng": {
            "latitude": end.latitude,
            "longitude": end.longitude
          }
        }
      },
      "travelMode": "DRIVE",
      "polylineQuality": "HIGH_QUALITY"
    };

    final response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "X-Goog-Api-Key": apiKey,
        "X-Goog-FieldMask": "routes.polyline.encodedPolyline"
      },
      body: jsonEncode(body),
    );

    print("Route API Response: ${response.body}");

    if (response.statusCode != 200) {
      print("Failed to fetch route: ${response.body}");
      return RouteResult(polylines: {}, markers: {});
    }

    final data = jsonDecode(response.body);

    if (data["routes"] == null || data["routes"].isEmpty) {
      print("No routes found");
      return RouteResult(polylines: {}, markers: {});
    }

    final encoded = data["routes"][0]["polyline"]["encodedPolyline"];

    final decodedPoints = decodePolyline(encoded);

      /// CREATE MARKERS
      final startMarker = Marker(
        markerId: const MarkerId("route_start"),
        position: start,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
      );

      final endMarker = Marker(
        markerId: const MarkerId("route_end"),
        position: end,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      );

      /// CREATE POLYLINE
      final routePolyline = Polyline(
        polylineId: const PolylineId("route_polyline"),
        points: decodedPoints,
        color: const Color(0xFF0A5172),
        width: 6,
        geodesic: true,
        startCap: Cap.roundCap,
        endCap: Cap.roundCap,
      );

      return RouteResult(
        polylines: {routePolyline},
        markers: {startMarker, endMarker},
      );
  }


  static List<LatLng> decodePolyline(String encoded) {
    List<LatLng> polyline = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;

      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);

      int dlat = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      lat += dlat;

      shift = 0;
      result = 0;

      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);

      int dlng = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      lng += dlng;

      polyline.add(LatLng(lat / 1e5, lng / 1e5));
    }

    return polyline;
  }

  static LatLngBounds createBoundsFromLatLng(LatLng p1, LatLng p2) {
    double southWestLat = p1.latitude < p2.latitude ? p1.latitude : p2.latitude;
    double southWestLng = p1.longitude < p2.longitude ? p1.longitude : p2.longitude;
    double northEastLat = p1.latitude > p2.latitude ? p1.latitude : p2.latitude;
    double northEastLng = p1.longitude > p2.longitude ? p1.longitude : p2.longitude;

    return LatLngBounds(
      southwest: LatLng(southWestLat, southWestLng),
      northeast: LatLng(northEastLat, northEastLng),
    );
  }


}

class RouteResult {
  final Set<Polyline> polylines;
  final Set<Marker> markers;

  RouteResult({
    required this.polylines,
    required this.markers,
  });
}