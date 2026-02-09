import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/services/camera_service.dart';
import '../../../../core/services/location_service.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/biodiversity_entry.dart';
import '../../domain/usecases/add_biodiversity_entry.dart';
import '../../domain/usecases/delete_biodiversity_entry.dart';
import '../../domain/usecases/get_all_biodiversity_entries.dart';
import '../../domain/usecases/get_biodiversity_entry.dart';
import 'biodiversity_event.dart';
import 'biodiversity_state.dart';

/// BLoC for managing biodiversity entries
class BiodiversityBloc extends Bloc<BiodiversityEvent, BiodiversityState> {
  final AddBiodiversityEntry addEntry;
  final GetAllBiodiversityEntries getAllEntries;
  final GetBiodiversityEntry getEntry;
  final DeleteBiodiversityEntry deleteEntry;
  final CameraService cameraService;
  final LocationService locationService;

  final _uuid = const Uuid();

  BiodiversityBloc({
    required this.addEntry,
    required this.getAllEntries,
    required this.getEntry,
    required this.deleteEntry,
    required this.cameraService,
    required this.locationService,
  }) : super(BiodiversityState.initial()) {
    on<LoadEntriesEvent>(_onLoadEntries);
    on<CaptureImageEvent>(_onCaptureImage);
    on<PickImageFromGalleryEvent>(_onPickImageFromGallery);
    on<GetCurrentLocationEvent>(_onGetCurrentLocation);
    on<SaveEntryEvent>(_onSaveEntry);
    on<DeleteEntryEvent>(_onDeleteEntry);
    on<ClearImageEvent>(_onClearImage);
    on<ResetAddEntryFormEvent>(_onResetAddEntryForm);
    on<ClearErrorEvent>(_onClearError);
  }

  /// Handles loading all entries
  Future<void> _onLoadEntries(
    LoadEntriesEvent event,
    Emitter<BiodiversityState> emit,
  ) async {
    emit(state.copyWith(status: BiodiversityStatus.loading));

    final result = await getAllEntries(const NoParams());

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: BiodiversityStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (entries) => emit(
        state.copyWith(
          status: BiodiversityStatus.loaded,
          entries: entries,
          clearError: true,
        ),
      ),
    );
  }

  /// Handles capturing an image
  Future<void> _onCaptureImage(
    CaptureImageEvent event,
    Emitter<BiodiversityState> emit,
  ) async {
    emit(
      state.copyWith(
        imageCaptureStatus: ImageCaptureStatus.capturing,
        clearImageError: true,
      ),
    );

    final result = await cameraService.captureImage();

    result.fold(
      (failure) => emit(
        state.copyWith(
          imageCaptureStatus: ImageCaptureStatus.error,
          imageCaptureError: failure.message,
        ),
      ),
      (imagePath) => emit(
        state.copyWith(
          imageCaptureStatus: ImageCaptureStatus.captured,
          capturedImagePath: imagePath,
          clearImageError: true,
        ),
      ),
    );
  }

  /// Handles picking an image from gallery
  Future<void> _onPickImageFromGallery(
    PickImageFromGalleryEvent event,
    Emitter<BiodiversityState> emit,
  ) async {
    emit(
      state.copyWith(
        imageCaptureStatus: ImageCaptureStatus.capturing,
        clearImageError: true,
      ),
    );

    final result = await cameraService.pickImageFromGallery();

    result.fold(
      (failure) => emit(
        state.copyWith(
          imageCaptureStatus: ImageCaptureStatus.error,
          imageCaptureError: failure.message,
        ),
      ),
      (imagePath) => emit(
        state.copyWith(
          imageCaptureStatus: ImageCaptureStatus.captured,
          capturedImagePath: imagePath,
          clearImageError: true,
        ),
      ),
    );
  }

  /// Handles getting current location
  Future<void> _onGetCurrentLocation(
    GetCurrentLocationEvent event,
    Emitter<BiodiversityState> emit,
  ) async {
    emit(
      state.copyWith(
        locationStatus: LocationStatus.fetching,
        clearLocationError: true,
      ),
    );

    final result = await locationService.getCurrentLocation();

    result.fold(
      (failure) => emit(
        state.copyWith(
          locationStatus: LocationStatus.error,
          locationError: failure.message,
        ),
      ),
      (coordinates) => emit(
        state.copyWith(
          locationStatus: LocationStatus.fetched,
          latitude: coordinates.latitude,
          longitude: coordinates.longitude,
          clearLocationError: true,
        ),
      ),
    );
  }

  /// Handles saving a new entry
  Future<void> _onSaveEntry(
    SaveEntryEvent event,
    Emitter<BiodiversityState> emit,
  ) async {
    // Validate required fields
    if (!state.hasImage) {
      emit(
        state.copyWith(
          saveStatus: SaveStatus.error,
          saveError: 'Please capture or select an image first.',
        ),
      );
      return;
    }

    if (!state.hasLocation) {
      emit(
        state.copyWith(
          saveStatus: SaveStatus.error,
          saveError: 'Please get your current location first.',
        ),
      );
      return;
    }

    if (event.name.trim().isEmpty) {
      emit(
        state.copyWith(
          saveStatus: SaveStatus.error,
          saveError: 'Please enter the species name.',
        ),
      );
      return;
    }

    emit(state.copyWith(saveStatus: SaveStatus.saving, clearSaveError: true));

    final entry = BiodiversityEntry(
      id: _uuid.v4(),
      name: event.name.trim(),
      imagePath: state.capturedImagePath!,
      latitude: state.latitude!,
      longitude: state.longitude!,
      timestamp: DateTime.now(),
    );

    final result = await addEntry(AddEntryParams(entry: entry));

    result.fold(
      (failure) => emit(
        state.copyWith(
          saveStatus: SaveStatus.error,
          saveError: failure.message,
        ),
      ),
      (savedEntry) {
        // Add the new entry to the list
        final updatedEntries = [savedEntry, ...state.entries];
        emit(
          state.copyWith(
            saveStatus: SaveStatus.saved,
            entries: updatedEntries,
            clearSaveError: true,
          ),
        );
      },
    );
  }

  /// Handles deleting an entry
  Future<void> _onDeleteEntry(
    DeleteEntryEvent event,
    Emitter<BiodiversityState> emit,
  ) async {
    emit(state.copyWith(status: BiodiversityStatus.loading));

    final result = await deleteEntry(DeleteEntryParams(id: event.id));

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: BiodiversityStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (success) {
        final updatedEntries =
            state.entries.where((e) => e.id != event.id).toList();
        emit(
          state.copyWith(
            status: BiodiversityStatus.loaded,
            entries: updatedEntries,
            clearError: true,
          ),
        );
      },
    );
  }

  /// Handles clearing the current image
  void _onClearImage(ClearImageEvent event, Emitter<BiodiversityState> emit) {
    emit(
      state.copyWith(
        imageCaptureStatus: ImageCaptureStatus.initial,
        clearImagePath: true,
        clearImageError: true,
      ),
    );
  }

  /// Handles resetting the add entry form
  void _onResetAddEntryForm(
    ResetAddEntryFormEvent event,
    Emitter<BiodiversityState> emit,
  ) {
    emit(state.resetAddEntryForm());
  }

  /// Handles clearing error messages
  void _onClearError(ClearErrorEvent event, Emitter<BiodiversityState> emit) {
    emit(
      state.copyWith(
        clearError: true,
        clearImageError: true,
        clearLocationError: true,
        clearSaveError: true,
      ),
    );
  }
}
