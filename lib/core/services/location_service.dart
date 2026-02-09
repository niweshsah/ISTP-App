import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';
import '../error/failures.dart';

/// Model class to hold location coordinates
class LocationCoordinates {
  final double latitude;
  final double longitude;
  final double accuracy;

  const LocationCoordinates({
    required this.latitude,
    required this.longitude,
    required this.accuracy,
  });

  @override
  String toString() =>
      'LocationCoordinates(lat: $latitude, lng: $longitude, accuracy: ${accuracy.toStringAsFixed(2)}m)';
}

/// Abstract class defining the location service interface
abstract class LocationService {
  /// Gets the current GPS coordinates
  /// Returns [LocationCoordinates] with latitude and longitude
  Future<Either<Failure, LocationCoordinates>> getCurrentLocation();

  /// Checks if location services are enabled
  Future<bool> isLocationServiceEnabled();

  /// Checks current permission status
  Future<LocationPermission> checkPermission();

  /// Requests location permission
  Future<LocationPermission> requestPermission();
}

/// Implementation of [LocationService] using geolocator package
class LocationServiceImpl implements LocationService {
  @override
  Future<Either<Failure, LocationCoordinates>> getCurrentLocation() async {
    try {
      // Check if location services are enabled
      final serviceEnabled = await isLocationServiceEnabled();
      if (!serviceEnabled) {
        return const Left(LocationServiceDisabledFailure());
      }

      // Check and request permission
      LocationPermission permission = await checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await requestPermission();
        if (permission == LocationPermission.denied) {
          return const Left(LocationPermissionFailure());
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return const Left(LocationPermissionFailure());
      }

      // Get current position with high accuracy
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 30),
        ),
      );

      return Right(
        LocationCoordinates(
          latitude: position.latitude,
          longitude: position.longitude,
          accuracy: position.accuracy,
        ),
      );
    } catch (e) {
      if (e is PermissionDeniedException) {
        return const Left(LocationPermissionFailure());
      }
      if (e is LocationServiceDisabledException) {
        return const Left(LocationServiceDisabledFailure());
      }
      return Left(LocationFailure('Failed to get location: ${e.toString()}'));
    }
  }

  @override
  Future<bool> isLocationServiceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }

  @override
  Future<LocationPermission> checkPermission() async {
    return await Geolocator.checkPermission();
  }

  @override
  Future<LocationPermission> requestPermission() async {
    return await Geolocator.requestPermission();
  }
}
