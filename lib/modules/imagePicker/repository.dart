import './datasources/camera_datasource.dart';

/// Defines how images are selected from the device.
abstract class ImagePickerRepository {
  /// Takes a photo with the camera.
  Future<String?> captureImage();
  /// Selects an image from the gallery.
  Future<String?> pickImageFromGalery();
}

/// Selects images using the device image picker.
class ImagePickerRepositoryImpl implements ImagePickerRepository {
  /// The image picker used by this repository.
  final ImagePickerDatasource datasource;

  /// Creates an image picker repository.
  ImagePickerRepositoryImpl({required this.datasource});

  @override
  Future<String?> captureImage() {
    return datasource.captureImage();
  }

  @override
  Future<String?> pickImageFromGalery() {
    return datasource.pickImageFromGallery();
  }
}
