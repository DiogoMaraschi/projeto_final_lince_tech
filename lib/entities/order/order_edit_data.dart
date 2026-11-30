import '../carrier.dart';
import '../customer/costumer.dart';
import 'order.dart';

/// Holds the order and related details needed by the edit screen.
class OrderEditData {
  /// The order being edited.
  final Order order;
  /// The carrier selected for the order.
  final Carrier carrier;
  /// The customer who placed the order.
  final Customer customer;

  /// Creates the data needed to edit an order.
  OrderEditData({
    required this.order,
    required this.customer,
    required this.carrier,
  });
}
