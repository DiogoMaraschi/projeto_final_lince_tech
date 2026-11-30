import 'package:dartz/dartz.dart';

import '../../../entities/product.dart';
import '../product_failure.dart';
import '../repository.dart';

/// Loads the products shown in the app.
class GetAllProductsUsecase {
  /// The product data store used by this use case.
  final ProductRepository repository;

  /// Creates this use case with its data store.
  GetAllProductsUsecase({required this.repository});

  /// Returns all products and any load failure.
  Future<Either<ProductListFailure, List<Product>>> call() async {
    return await repository.getAllProducts();
  }
}
