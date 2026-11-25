import 'package:flutter/material.dart';

import '../../../entities/product.dart';
import '../../../modules/product/product_failure.dart';
import '../../../modules/product/usecases/get_all_products_usecase.dart';

class ProductListController with ChangeNotifier {
  final GetAllProductsUsecase _getProductsUsecase;

  ProductListController({required this._getProductsUsecase});

  bool _isLoading = false;

  List<Product> _products = [];

  bool get isLoading => _isLoading;

  List<Product> get products => List.unmodifiable(_products);

  ProductListFailure? error;

  Future<void> getAllProducts() async {
    error = null;
    _isLoading = true;
    notifyListeners();

    try {
      final result = await _getProductsUsecase();

      result.fold(
        (failure) {
          error = failure;
        },
        (list) {
          _products = list;
          error = null;
        },
      );
    } on Exception catch (e) {
      debugPrint('Erro $e');
      error = ProductListFailure.productsLoadFailed;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
