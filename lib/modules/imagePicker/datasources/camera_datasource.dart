import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Takes photos and selects images from the device gallery.
class ImagePickerDatasource {
  /// The package client used to select images.
  final ImagePicker _picker = ImagePicker();

  /// Takes a photo and saves a local copy.
  Future<String?> captureImage() {
    return _pickAndSaveImage(ImageSource.camera);
  }

  /// Selects an image and saves a local copy.
  Future<String?> pickImageFromGallery() {
    return _pickAndSaveImage(ImageSource.gallery);
  }

  Future<String?> _pickAndSaveImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(
      source: source,
      maxWidth: 1000,
      imageQuality: 80,
    );

    if (pickedFile == null) return null;

    final directory = await getApplicationDocumentsDirectory();
    final extension = p.extension(pickedFile.path);
    final fileName = 'foto_${DateTime.now().microsecondsSinceEpoch}$extension';
    final path = p.join(directory.path, fileName);

    await File(pickedFile.path).copy(path);
    return path;
  }
}
