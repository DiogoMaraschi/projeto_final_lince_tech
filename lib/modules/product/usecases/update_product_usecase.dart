import 'package:dartz/dartz.dart';

import '../../../entities/product.dart';
import '../product_failure.dart';
import '../repository.dart';

class UpdateProductUsecase {
  final ProductRepository repository;

  UpdateProductUsecase({required this.repository});

  Future<Either<ProductFailure, int>> call(Product product) async {
    if(product.id == null){
      return const Left(ProductFailure.productNotFound);
    }

    return repository.update(product);
  }
}
