import 'package:flutter/material.dart';

import '../../../entities/product.dart';
import '../../../modules/product/product_failure.dart';
import '../../../modules/product/usecases/get_all_products_usecase.dart';

/// Manages the product list, loading state, and search.
class ProductListController with ChangeNotifier {
  final GetAllProductsUsecase _getProductsUsecase;

  /// Creates a controller with the operation used to load products.
  ProductListController({required this._getProductsUsecase});

  bool _isLoading = false;

  List<Product> _products = [];

  /// Whether the product list is currently loading.
  bool get isLoading => _isLoading;

  /// The active products loaded from the database.
  List<Product> get products => List.unmodifiable(_products);

  /// The latest error while loading products.
  ProductListFailure? error;

  String _searchQuery = '';

  /// Loads all active products.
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

  /// Updates the text used to filter products.
  void search(String value) {
    _searchQuery = value.trim().toLowerCase();
    notifyListeners();
  }

  /// The products that match the current search text.
  List<Product> get filteredProducts {
    if (_searchQuery.isEmpty) return products;

    return _products.where((product) {
      return product.name.toLowerCase().contains(_searchQuery) ||
          product.brand.toLowerCase().contains(_searchQuery) ||
          product.barcode.contains(_searchQuery);
    }).toList();
  }
}
