import 'package:dartz/dartz.dart';

import '../../../entities/order/order_summary.dart';
import '../order_failure.dart';
import '../repository.dart';

/// Loads the orders shown in the order list.
class GetAllOrderSummariesUsecase {
  /// The order data store used by this use case.
  final OrderRepository repository;

  /// Creates this use case with its data store.
  GetAllOrderSummariesUsecase({required this.repository});

  /// Returns all order summaries and any load failure.
  Future<Either<OrderSummaryFailure, List<OrderSummary>>> call() async {
    return await repository.getAllOrderSummaries();
  }
}
