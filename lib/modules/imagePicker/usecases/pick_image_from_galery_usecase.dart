import '../repository.dart';

/// Picks an image from the device gallery.
class PickImageFromGaleryUsecase {
  /// The image picker used by this use case.
  final ImagePickerRepository repository;

  /// Creates this use case with its image picker.
  PickImageFromGaleryUsecase({required this.repository});

  /// Returns the selected image path, or null if no image was selected.
  Future<String?> call() async{
    return repository.pickImageFromGalery();
  }


}
