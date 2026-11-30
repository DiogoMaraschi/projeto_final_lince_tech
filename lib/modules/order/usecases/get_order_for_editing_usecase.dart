import '../../../entities/order/order_edit_data.dart';
import '../repository.dart';

/// Loads an order and its related details for editing.
class GetOrderForEditingUsecase {
  /// The order data store used by this use case.
  final OrderRepository repository;

  /// Creates this use case with its data store.
  GetOrderForEditingUsecase({required this.repository});

  /// Returns the order details, or null when the order is not found.
  Future<OrderEditData?> call(int orderId) async{
    return await repository.getOrderForEditing(orderId);
  }
}
