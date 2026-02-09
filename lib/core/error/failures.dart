import 'package:equatable/equatable.dart';

/// Base class for all failures in the application
abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

/// Failure when camera permission is denied
class CameraPermissionFailure extends Failure {
  const CameraPermissionFailure()
    : super(
        'Camera permission denied. Please grant camera access to capture photos.',
      );
}

/// Failure when camera operation fails
class CameraFailure extends Failure {
  const CameraFailure([
    super.message = 'Failed to capture image. Please try again.',
  ]);
}

/// Failure when location permission is denied
class LocationPermissionFailure extends Failure {
  const LocationPermissionFailure()
    : super(
        'Location permission denied. Please grant location access to record coordinates.',
      );
}

/// Failure when location service is disabled
class LocationServiceDisabledFailure extends Failure {
  const LocationServiceDisabledFailure()
    : super('Location services are disabled. Please enable GPS to continue.');
}

/// Failure when location fetch fails
class LocationFailure extends Failure {
  const LocationFailure([
    super.message = 'Failed to get current location. Please try again.',
  ]);
}

/// Failure when database operation fails
class DatabaseFailure extends Failure {
  const DatabaseFailure([
    super.message = 'Database operation failed. Please try again.',
  ]);
}

/// Failure when file system operation fails
class FileSystemFailure extends Failure {
  const FileSystemFailure([
    super.message = 'File system operation failed. Please try again.',
  ]);
}

/// Generic server failure
class ServerFailure extends Failure {
  const ServerFailure([
    super.message = 'Server error occurred. Please try again later.',
  ]);
}

/// Generic unexpected failure
class UnexpectedFailure extends Failure {
  const UnexpectedFailure([
    super.message = 'An unexpected error occurred. Please try again.',
  ]);
}
