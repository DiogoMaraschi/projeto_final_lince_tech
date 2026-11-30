import 'package:dartz/dartz.dart';

import '../../../entities/product.dart';
import '../product_failure.dart';
import '../repository.dart';

/// Updates a product's details.
class UpdateProductUsecase {
  /// The product data store used by this use case.
  final ProductRepository repository;

  /// Creates this use case with its data store.
  UpdateProductUsecase({required this.repository});

  /// Checks the product ID, then saves the changes.
  Future<Either<ProductFailure, int>> call(Product product) async {
    if(product.id == null){
      return const Left(ProductFailure.productNotFound);
    }

    return repository.update(product);
  }
}
