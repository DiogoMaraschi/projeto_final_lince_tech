import '../repository.dart';

/// Removes a product from the active product list.
class DeleteProductUsecase {
  /// The product data store used by this use case.
  final ProductRepository repository;

  /// Creates this use case with its data store.
  DeleteProductUsecase({required this.repository});

  /// Removes the product with the given ID.
  Future<int> call(int id) async {
    return await repository.softDelete(id);
  }
}
