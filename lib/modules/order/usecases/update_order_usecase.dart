import 'package:dartz/dartz.dart' hide Order;

import '../../../entities/order/order.dart';
import '../../../entities/profile.dart';
import '../order_failure.dart';
import '../repository.dart';

/// Updates an order after checking its required data.
class UpdateOrderUsecase {
  /// The order data store used by this use case.
  final OrderRepository repository;

  /// Creates this use case with its data store.
  UpdateOrderUsecase({required this.repository});

  /// Checks the profile and order before saving the changes.
  Future<Either<OrderFailure, int>> call({
    required Order order,
    required Profile? profile,
  }) async {

    if (!_isOrderValid(order)) {
      return const Left(OrderFailure.invalidOrder);
    }

    if (!_isValidCoordinates(profile)) {
      return const Left(OrderFailure.profileCoordinatesMissing);
    }

    final result = await repository.update(order.id!, order);

    return result.fold(
      Left<OrderFailure, int>.new,
      (updatedRows) => updatedRows == 0
          ? Left(OrderFailure.orderNotFound)
          : Right(updatedRows),
    );
  }

  bool _isValidCoordinates(Profile? profile) {
    if (profile == null) return false;

    return profile.latitude.isFinite &&
        profile.longitude.isFinite &&
        profile.latitude >= -90 &&
        profile.latitude <= 90 &&
        profile.longitude >= -180 &&
        profile.longitude <= 180;
  }

  bool _isOrderValid(Order order) {
    return order.id != null &&
        order.customerId > 0 &&
        order.carrierId > 0 &&
        order.items.isNotEmpty &&
        order.items.every(
          (item) =>
              item.product.id != null &&
              item.quantity > 0 &&
              item.unitPrice >= 0,
        );
  }
}
