import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import '../error/exceptions.dart';
import '../error/failures.dart';

/// Abstract class defining the camera service interface
abstract class CameraService {
  /// Captures an image using the device camera
  /// Returns the path to the saved image file
  Future<Either<Failure, String>> captureImage();

  /// Picks an image from the gallery
  /// Returns the path to the saved image file
  Future<Either<Failure, String>> pickImageFromGallery();
}

/// Implementation of [CameraService] using image_picker package
class CameraServiceImpl implements CameraService {
  final ImagePicker _imagePicker;

  CameraServiceImpl({ImagePicker? imagePicker})
    : _imagePicker = imagePicker ?? ImagePicker();

  @override
  Future<Either<Failure, String>> captureImage() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
        maxWidth: 1920,
        maxHeight: 1080,
        preferredCameraDevice: CameraDevice.rear,
      );

      if (image == null) {
        return const Left(CameraFailure('Image capture was cancelled.'));
      }

      // Save image to app documents directory for persistence
      final savedPath = await _saveImageToAppDirectory(image);
      return Right(savedPath);
    } on CameraPermissionException {
      return const Left(CameraPermissionFailure());
    } catch (e) {
      // Handle permission denied from image_picker
      if (e.toString().contains('permission') ||
          e.toString().contains('Permission')) {
        return const Left(CameraPermissionFailure());
      }
      return Left(CameraFailure('Failed to capture image: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, String>> pickImageFromGallery() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1920,
        maxHeight: 1080,
      );

      if (image == null) {
        return const Left(CameraFailure('No image was selected.'));
      }

      // Save image to app documents directory for persistence
      final savedPath = await _saveImageToAppDirectory(image);
      return Right(savedPath);
    } catch (e) {
      if (e.toString().contains('permission') ||
          e.toString().contains('Permission')) {
        return const Left(CameraPermissionFailure());
      }
      return Left(CameraFailure('Failed to pick image: ${e.toString()}'));
    }
  }

  /// Saves the captured/picked image to the app's documents directory
  /// Returns the path to the saved file
  Future<String> _saveImageToAppDirectory(XFile image) async {
    final directory = await getApplicationDocumentsDirectory();
    final biodiversityDir = Directory('${directory.path}/biodiversity_images');

    if (!await biodiversityDir.exists()) {
      await biodiversityDir.create(recursive: true);
    }

    final fileName =
        'biodiversity_${DateTime.now().millisecondsSinceEpoch}.jpg';
    final savedPath = '${biodiversityDir.path}/$fileName';

    await image.saveTo(savedPath);

    return savedPath;
  }
}
