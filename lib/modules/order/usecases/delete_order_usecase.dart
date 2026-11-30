import '../repository.dart';

/// Removes an order from the active order list.
class DeleteOrderUsecase {
  /// The order data store used by this use case.
  final OrderRepository repository;

  /// Creates this use case with its data store.
  DeleteOrderUsecase({required this.repository});

  /// Removes the order with the given ID.
  Future<int> call(int orderId) async{
    return await repository.softDelete(orderId);
  }
}
