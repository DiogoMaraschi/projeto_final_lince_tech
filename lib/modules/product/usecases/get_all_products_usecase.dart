import 'package:dartz/dartz.dart';

import '../../../entities/product.dart';
import '../product_failure.dart';
import '../repository.dart';

class GetAllProductsUsecase {
  final ProductRepository repository;

  GetAllProductsUsecase({required this.repository});

  Future<Either<ProductListFailure, List<Product>>> call() async {
    return await repository.getAllProducts();
  }
}
