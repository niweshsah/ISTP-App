import '../../domain/entities/biodiversity_entry.dart';

/// Data model for BiodiversityEntry with JSON serialization
/// Used for database storage and API communication
class BiodiversityEntryModel extends BiodiversityEntry {
  const BiodiversityEntryModel({
    required super.id,
    required super.name,
    required super.imagePath,
    required super.latitude,
    required super.longitude,
    required super.timestamp,
  });

  /// Creates a [BiodiversityEntryModel] from a JSON map
  factory BiodiversityEntryModel.fromJson(Map<String, dynamic> json) {
    return BiodiversityEntryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      imagePath: json['imagePath'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  /// Converts this model to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imagePath': imagePath,
      'latitude': latitude,
      'longitude': longitude,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  /// Creates a [BiodiversityEntryModel] from a domain entity
  factory BiodiversityEntryModel.fromEntity(BiodiversityEntry entity) {
    return BiodiversityEntryModel(
      id: entity.id,
      name: entity.name,
      imagePath: entity.imagePath,
      latitude: entity.latitude,
      longitude: entity.longitude,
      timestamp: entity.timestamp,
    );
  }

  /// Converts this model to a domain entity
  BiodiversityEntry toEntity() {
    return BiodiversityEntry(
      id: id,
      name: name,
      imagePath: imagePath,
      latitude: latitude,
      longitude: longitude,
      timestamp: timestamp,
    );
  }

  @override
  BiodiversityEntryModel copyWith({
    String? id,
    String? name,
    String? imagePath,
    double? latitude,
    double? longitude,
    DateTime? timestamp,
  }) {
    return BiodiversityEntryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      imagePath: imagePath ?? this.imagePath,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
