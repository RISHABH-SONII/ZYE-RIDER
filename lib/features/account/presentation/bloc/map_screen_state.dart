import 'package:equatable/equatable.dart';

class MapScreenState extends Equatable {
  final bool isOnline;
  final double? lat;
  final double? lng;

  const MapScreenState({
    this.isOnline = false,
    this.lat,
    this.lng,
  });

  MapScreenState copyWith({
    bool? isOnline,
    double? lat,
    double? lng,
  }) {
    return MapScreenState(
      isOnline: isOnline ?? this.isOnline,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
    );
  }

  @override
  List<Object?> get props => [isOnline, lat, lng];
}