import 'package:equatable/equatable.dart';
import '../../domain/entities/biodiversity_entry.dart';

/// Enum representing the status of the BLoC operations
enum BiodiversityStatus { initial, loading, loaded, error }

/// Enum representing image capture status
enum ImageCaptureStatus { initial, capturing, captured, error }

/// Enum representing location fetch status
enum LocationStatus { initial, fetching, fetched, error }

/// Enum representing save operation status
enum SaveStatus { initial, saving, saved, error }

/// State class for Biodiversity BLoC
class BiodiversityState extends Equatable {
  final BiodiversityStatus status;
  final List<BiodiversityEntry> entries;
  final String? errorMessage;

  // Add Entry form state
  final ImageCaptureStatus imageCaptureStatus;
  final String? capturedImagePath;
  final String? imageCaptureError;

  final LocationStatus locationStatus;
  final double? latitude;
  final double? longitude;
  final String? locationError;

  final SaveStatus saveStatus;
  final String? saveError;

  const BiodiversityState({
    this.status = BiodiversityStatus.initial,
    this.entries = const [],
    this.errorMessage,
    this.imageCaptureStatus = ImageCaptureStatus.initial,
    this.capturedImagePath,
    this.imageCaptureError,
    this.locationStatus = LocationStatus.initial,
    this.latitude,
    this.longitude,
    this.locationError,
    this.saveStatus = SaveStatus.initial,
    this.saveError,
  });

  /// Initial state factory
  factory BiodiversityState.initial() {
    return const BiodiversityState();
  }

  /// Check if we have a valid image
  bool get hasImage =>
      capturedImagePath != null && capturedImagePath!.isNotEmpty;

  /// Check if we have valid location
  bool get hasLocation => latitude != null && longitude != null;

  /// Check if form is ready to save
  bool get canSave =>
      hasImage && hasLocation && saveStatus != SaveStatus.saving;

  @override
  List<Object?> get props => [
    status,
    entries,
    errorMessage,
    imageCaptureStatus,
    capturedImagePath,
    imageCaptureError,
    locationStatus,
    latitude,
    longitude,
    locationError,
    saveStatus,
    saveError,
  ];

  /// Creates a copy of this state with the given fields replaced
  BiodiversityState copyWith({
    BiodiversityStatus? status,
    List<BiodiversityEntry>? entries,
    String? errorMessage,
    bool clearError = false,
    ImageCaptureStatus? imageCaptureStatus,
    String? capturedImagePath,
    bool clearImagePath = false,
    String? imageCaptureError,
    bool clearImageError = false,
    LocationStatus? locationStatus,
    double? latitude,
    bool clearLatitude = false,
    double? longitude,
    bool clearLongitude = false,
    String? locationError,
    bool clearLocationError = false,
    SaveStatus? saveStatus,
    String? saveError,
    bool clearSaveError = false,
  }) {
    return BiodiversityState(
      status: status ?? this.status,
      entries: entries ?? this.entries,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      imageCaptureStatus: imageCaptureStatus ?? this.imageCaptureStatus,
      capturedImagePath:
          clearImagePath ? null : (capturedImagePath ?? this.capturedImagePath),
      imageCaptureError:
          clearImageError
              ? null
              : (imageCaptureError ?? this.imageCaptureError),
      locationStatus: locationStatus ?? this.locationStatus,
      latitude: clearLatitude ? null : (latitude ?? this.latitude),
      longitude: clearLongitude ? null : (longitude ?? this.longitude),
      locationError:
          clearLocationError ? null : (locationError ?? this.locationError),
      saveStatus: saveStatus ?? this.saveStatus,
      saveError: clearSaveError ? null : (saveError ?? this.saveError),
    );
  }

  /// Reset the add entry form state
  BiodiversityState resetAddEntryForm() {
    return copyWith(
      imageCaptureStatus: ImageCaptureStatus.initial,
      clearImagePath: true,
      clearImageError: true,
      locationStatus: LocationStatus.initial,
      clearLatitude: true,
      clearLongitude: true,
      clearLocationError: true,
      saveStatus: SaveStatus.initial,
      clearSaveError: true,
    );
  }
}
