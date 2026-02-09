/// Base exception class for all custom exceptions
class AppException implements Exception {
  final String message;

  const AppException(this.message);

  @override
  String toString() => message;
}

/// Exception when camera permission is denied
class CameraPermissionException extends AppException {
  const CameraPermissionException() : super('Camera permission denied');
}

/// Exception when camera operation fails
class CameraException extends AppException {
  const CameraException([super.message = 'Camera operation failed']);
}

/// Exception when location permission is denied
class LocationPermissionException extends AppException {
  const LocationPermissionException() : super('Location permission denied');
}

/// Exception when location service is disabled
class LocationServiceDisabledException extends AppException {
  const LocationServiceDisabledException() : super('Location service disabled');
}

/// Exception when location operation fails
class LocationException extends AppException {
  const LocationException([super.message = 'Location operation failed']);
}

/// Exception when database operation fails
class DatabaseException extends AppException {
  const DatabaseException([super.message = 'Database operation failed']);
}

/// Exception when file system operation fails
class FileSystemException extends AppException {
  const FileSystemException([super.message = 'File system operation failed']);
}
