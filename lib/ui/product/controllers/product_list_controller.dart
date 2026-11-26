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

  String _searchQuery = '';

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

  void search(String value) {
    _searchQuery = value.trim().toLowerCase();
    notifyListeners();
  }

  List<Product> get filteredProducts {
    if (_searchQuery.isEmpty) return products;

    return _products.where((product) {
      return product.name.toLowerCase().contains(_searchQuery) ||
          product.brand.toLowerCase().contains(_searchQuery) ||
          product.barcode.contains(_searchQuery);
    }).toList();
  }
}
