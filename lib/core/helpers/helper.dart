import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Helper {
  static Future<bool> checkPermissions() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print('⚠️ Location services are disabled.');
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        print('🚫 Location permissions denied.');
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      print('❌ Location permissions permanently denied.');
      return false;
    }
    return true;
  }

  static Future<String> getAddress(LatLng location) async {
    try {
      final placemarks = await placemarkFromCoordinates(
        location.latitude,
        location.longitude,
      );

      if (placemarks.isEmpty) return "";

      final place = placemarks.first;
      final parts = [
        place.name,
        place.subLocality,
        place.locality,
        place.administrativeArea,
        place.postalCode,
        place.country,
      ];

      final filtered = <String>[];
      for (final p in parts) {
        if (p != null && p.trim().isNotEmpty && !filtered.contains(p.trim())) {
          filtered.add(p.trim());
        }
      }

      return filtered.join(", ");
    } catch (e) {
      print("❌ Address parse failed: $e");
      return "";
    }
  }

  static LatLng parseLocation(dynamic raw) {
    try {
      if (raw is String && raw.contains("latitude=")) {
        final lat =
        double.parse(raw.split("latitude=").last.split(",").first.trim());
        final lng = double.parse(
            raw.split("longitude=").last.replaceAll(")", "").trim());
        return LatLng(lat, lng);
      }
      if (raw is Map) {
        return LatLng(raw["latitude"], raw["longitude"]);
      }
    } catch (e) {
      print("❌ Failed to parse location: $e");
    }
    return const LatLng(0, 0);
  }
}