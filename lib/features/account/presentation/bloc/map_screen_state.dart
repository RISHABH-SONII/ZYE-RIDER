import 'package:equatable/equatable.dart';

class MapScreenState extends Equatable {
  final bool isOnline;
  final double? lat;
  final double? lng;
  final bool isProcessing;
  final String? errorMessage;
  final DateTime? lastPublishTime;
  final String? lastPublishDetails;

  const MapScreenState({
    this.isOnline = false,
    this.lat,
    this.lng,
    this.isProcessing = false,
    this.errorMessage,
    this.lastPublishTime,
    this.lastPublishDetails,
  });

  MapScreenState copyWith({
    bool? isOnline,
    double? lat,
    double? lng,
    bool? isProcessing,
    String? errorMessage,
    bool clearErrorMessage = false,
    DateTime? lastPublishTime,
    bool resetPublishTime = false,
    String? lastPublishDetails,
    bool resetPublishDetails = false,
  }) {
    return MapScreenState(
      isOnline: isOnline ?? this.isOnline,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      isProcessing: isProcessing ?? this.isProcessing,
      errorMessage:
          clearErrorMessage ? null : (errorMessage ?? this.errorMessage),
      lastPublishTime:
          resetPublishTime ? null : (lastPublishTime ?? this.lastPublishTime),
      lastPublishDetails: resetPublishDetails
          ? null
          : (lastPublishDetails ?? this.lastPublishDetails),
    );
  }

  @override
  List<Object?> get props => [
        isOnline,
        lat,
        lng,
        isProcessing,
        errorMessage,
        lastPublishTime,
        lastPublishDetails
      ];
}