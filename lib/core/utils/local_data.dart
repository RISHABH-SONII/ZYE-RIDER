import 'package:flutter/material.dart';
import 'package:zye_rides/core/theme/colors.dart';

// Vehicle type options with icons and colors
final List<Map<String, dynamic>> vehicleOptions = [
  {
    'value': 'Auto',
    'icon': Icons.electric_rickshaw,
    'color': Color(0xFFFFA726), // Orange
  },
  {
    'value': 'Car',
    'icon': Icons.directions_car,
    'color': const Color(0xFF42A5F5), // Blue
  },
];

// Gender options with icons and colors
final List<Map<String, dynamic>> genderOptions = [
  {
    'value': 'Male',
    'icon': Icons.man,
    'color': const Color(0xFF42A5F5), // Blue
  },
  {
    'value': 'Female',
    'icon': Icons.woman,
    'color': const Color(0xFFEC407A), // Pink
  },
  {
    'value': 'Other',
    'icon': Icons.people,
    'color': kMainColor, // Theme color
  },
];

// Vehicle type options with icons and colors
final List<Map<String, dynamic>> vehicleOptions1 = [
  {
    'value': 'Hatchback',
    'icon': Icons.directions_car,
    'color': const Color(0xFF42A5F5), // Blue
  },
  {
    'value': 'Sedan',
    'icon': Icons.directions_car,
    'color': const Color(0xFF26A69A), // Teal
  },
  {
    'value': 'Station-Wagon',
    'icon': Icons.airport_shuttle,
    'color': const Color(0xFFEC407A), // Pink
  },
  {
    'value': 'SUV',
    'icon': Icons.directions_car,
    'color': const Color(0xFF7E57C2), // Purple
  },
  {
    'value': 'Hatchback-AC',
    'icon': Icons.directions_car,
    'color': const Color(0xFF42A5F5), // Blue
    'hasAC': true,
  },
  {
    'value': 'Sedan-AC',
    'icon': Icons.directions_car,
    'color': const Color(0xFF26A69A), // Teal
    'hasAC': true,
  },
  {
    'value': 'Station-Wagon-AC',
    'icon': Icons.airport_shuttle,
    'color': const Color(0xFFEC407A), // Pink
    'hasAC': true,
  },
  {
    'value': 'SUV-AC',
    'icon': Icons.directions_car,
    'color': const Color(0xFF7E57C2), // Purple
    'hasAC': true,
  },
  // Add Auto and Car options to match registration options
  {
    'value': 'Auto',
    'icon': Icons.electric_rickshaw,
    'color': const Color(0xFFFFA726), // Orange
  },
  {
    'value': 'Car',
    'icon': Icons.directions_car,
    'color': const Color(0xFF42A5F5), // Blue
  },
];