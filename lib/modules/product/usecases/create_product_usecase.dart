import 'package:dartz/dartz.dart';

import '../../../entities/product.dart';
import '../product_failure.dart';
import '../repository.dart';

/// Creates a product or restores a removed product.
class CreateProductUsecase {
  /// The product data store used by this use case.
  final ProductRepository repository;

  /// Creates this use case with its data store.
  CreateProductUsecase({required this.repository});

  /// Saves the product and returns the result.
  Future<Either<ProductFailure, int>> call(Product product) {
    return repository.createOrReactivate(product);
  }
}
