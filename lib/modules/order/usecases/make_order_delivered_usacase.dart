import 'package:dartz/dartz.dart';

import '../order_failure.dart';
import '../repository.dart';

/// Marks an order as delivered.
class MakeOrderDeliveredUsacase {
  /// The order data store used by this use case.
  final OrderRepository _repository;

  /// Creates this use case with its data store.
  MakeOrderDeliveredUsacase({required this._repository});

  /// Saves the delivery date and returns the result.
  Future<Either<OrderDeliveryFailure, int>> call(int id) async{
    return _repository.makeOrderDelivered(id);
  }
}
