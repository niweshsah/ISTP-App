import 'package:equatable/equatable.dart';

/// Base class for all Biodiversity events
abstract class BiodiversityEvent extends Equatable {
  const BiodiversityEvent();

  @override
  List<Object?> get props => [];
}

/// Event to load all biodiversity entries
class LoadEntriesEvent extends BiodiversityEvent {
  const LoadEntriesEvent();
}

/// Event to capture an image using the camera
class CaptureImageEvent extends BiodiversityEvent {
  const CaptureImageEvent();
}

/// Event to pick an image from gallery
class PickImageFromGalleryEvent extends BiodiversityEvent {
  const PickImageFromGalleryEvent();
}

/// Event to get current location
class GetCurrentLocationEvent extends BiodiversityEvent {
  const GetCurrentLocationEvent();
}

/// Event to save a new biodiversity entry
class SaveEntryEvent extends BiodiversityEvent {
  final String name;

  const SaveEntryEvent({required this.name});

  @override
  List<Object?> get props => [name];
}

/// Event to delete a biodiversity entry
class DeleteEntryEvent extends BiodiversityEvent {
  final String id;

  const DeleteEntryEvent({required this.id});

  @override
  List<Object?> get props => [id];
}

/// Event to clear the current image
class ClearImageEvent extends BiodiversityEvent {
  const ClearImageEvent();
}

/// Event to reset the add entry form
class ResetAddEntryFormEvent extends BiodiversityEvent {
  const ResetAddEntryFormEvent();
}

/// Event to clear any error messages
class ClearErrorEvent extends BiodiversityEvent {
  const ClearErrorEvent();
}
