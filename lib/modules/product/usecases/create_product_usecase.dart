import 'package:dartz/dartz.dart';

import '../../../entities/product.dart';
import '../product_failure.dart';
import '../repository.dart';

class CreateProductUsecase {
  final ProductRepository repository;

  CreateProductUsecase({required this.repository});

  Future<Either<ProductFailure, int>> call(Product product) {
    return repository.createOrReactivate(product);
  }
}
