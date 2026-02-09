import 'package:equatable/equatable.dart';

/// Entity representing a biodiversity entry
/// This is the core business object used throughout the domain layer
class BiodiversityEntry extends Equatable {
  final String id;
  final String name;
  final String imagePath;
  final double latitude;
  final double longitude;
  final DateTime timestamp;

  const BiodiversityEntry({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.latitude,
    required this.longitude,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    imagePath,
    latitude,
    longitude,
    timestamp,
  ];

  @override
  String toString() {
    return 'BiodiversityEntry(id: $id, name: $name, lat: $latitude, lng: $longitude, timestamp: $timestamp)';
  }

  /// Creates a copy of this entry with the given fields replaced with new values
  BiodiversityEntry copyWith({
    String? id,
    String? name,
    String? imagePath,
    double? latitude,
    double? longitude,
    DateTime? timestamp,
  }) {
    return BiodiversityEntry(
      id: id ?? this.id,
      name: name ?? this.name,
      imagePath: imagePath ?? this.imagePath,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
