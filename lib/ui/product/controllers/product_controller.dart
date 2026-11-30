import 'package:flutter/material.dart';
import '../../../core/utils/digits_only.dart';
import '../../../entities/product.dart';
import '../../../modules/imagePicker/usecases/capture_image_usecase.dart';
import '../../../modules/imagePicker/usecases/pick_image_from_galery_usecase.dart';
import '../../../modules/product/product_failure.dart';
import '../../../modules/product/usecases/create_product_usecase.dart';
import '../../../modules/product/usecases/delete_product_usecase.dart';
import '../../../modules/product/usecases/update_product_usecase.dart';

/// Manages the product form and its image selection.
class ProductController with ChangeNotifier {
  Product? _productReceived;
  final CreateProductUsecase _createProductUsecase;
  final CaptureImageUsecase _captureImageUsecase;
  final UpdateProductUsecase _updateProductUsecase;
  final DeleteProductUsecase _deleteProductUsecase;
  final PickImageFromGaleryUsecase _pickImageFromGaleryUsecase;

  /// Creates a controller with the operations used by the product form.
  ProductController({
    required this._createProductUsecase,
    required this._captureImageUsecase,
    required this._updateProductUsecase,
    required this._deleteProductUsecase,
    required this._pickImageFromGaleryUsecase,
    Product? product,
  }) : _productReceived = product {
    if (product != null) {
      _fillFields(product);
    }
  }

  /// Controls the product name field.
  final nameController = TextEditingController();
  /// Controls the barcode field.
  final barcodeController = TextEditingController();
  /// Controls the description field.
  final descriptionController = TextEditingController();
  /// Controls the brand field.
  final brandController = TextEditingController();
  /// Controls the sale price field.
  final salePriceController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    barcodeController.dispose();
    descriptionController.dispose();
    brandController.dispose();
    salePriceController.dispose();

    super.dispose();
  }

  String? _imagePath;

  /// The local path of the selected image.
  String? get imagePath => _imagePath;

  /// Whether this form is editing an existing product.
  bool get isEditing => _productReceived != null;

  /// The latest failure while saving the product.
  ProductFailure? error;

  /// Takes a photo and selects it for the product.
  Future<void> captureImage() async {
    final path = await _captureImageUsecase();

    if (path != null) {
      _imagePath = path;
      notifyListeners();
    }
  }

  /// Selects an image from the gallery for the product.
  Future<void> pickImageFromGalery() async {
    final path = await _pickImageFromGaleryUsecase();

    if (path != null) {
      _imagePath = path;
      notifyListeners();
    }
  }

  /// Removes the currently selected product image.
  void deleteSelectedImage() {
    _imagePath = null;
    notifyListeners();
  }

  /// Creates or updates the product and reports whether it succeeded.
  Future<bool> saveProduct() async {
    final productEdited = Product(
      id: _productReceived?.id,
      name: nameController.text,
      barcode: barcodeController.text,
      description: descriptionController.text,
      brand: brandController.text,
      imagePath: _imagePath,
      salePrice: _parseMoney(salePriceController.text),
    );

    try {
      final result = isEditing
          ? await _updateProductUsecase(productEdited)
          : await _createProductUsecase(productEdited);

      return result.fold<bool>(
        (failure) {
          error = failure;
          return false;
        },
        (_) {
          error = null;
          return true;
        },
      );
    } on Exception catch (e) {
      debugPrint('Erro $e');
      error = ProductFailure.saveFailed;
      return false;
    } finally {
      notifyListeners();
    }
  }

  double _parseMoney(String value) {
    final digits = digitsOnly(value);
    return int.parse(digits) / 100;
  }

  void _fillFields(Product product) {
    nameController.text = product.name;
    barcodeController.text = product.barcode;
    brandController.text = product.brand;
    descriptionController.text = product.description ?? '';
    _imagePath = product.imagePath;
    salePriceController.text = product.salePrice.toString();
  }

  /// Removes the current product and reports whether it succeeded.
  Future<bool> delete() async {
    if (_productReceived?.id == null) {
      return false;
    }

    try {
      await _deleteProductUsecase(_productReceived!.id!);
      return true;
    } catch (e) {
      return false;
    }
  }
}
