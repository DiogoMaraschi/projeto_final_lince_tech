import '../repository.dart';

/// Takes a photo with the device camera.
class CaptureImageUsecase {
  /// The image picker used by this use case.
  final ImagePickerRepository repository;

  /// Creates this use case with its image picker.
  CaptureImageUsecase({required this.repository});

  /// Returns the photo path, or null if no photo was taken.
  Future<String?> call() async {
    return repository.captureImage();
  }
}
