import 'payment_type.dart';

/// Stores the main details shown in the order list.
class OrderSummary {
  /// The order's database ID.
  int id;
  /// The name of the customer who placed the order.
  String customerName;
  /// The date and time the order was created.
  String createdAt;
  /// The number of products in the order.
  int productsCount;
  /// The payment details for the order.
  PaymentItem paymentItem;
  /// The order's total price.
  double total;
  /// The delivery date, if the order was delivered.
  final String? deliveredAt;
  /// The expected delivery date, if available.
  final String? estimatedDeliveredAt;

  /// Creates an order summary.
  OrderSummary({
    required this.id,
    required this.customerName,
    required this.createdAt,
    required this.paymentItem,
    required this.productsCount,
    required this.total,
    this.deliveredAt,
    this.estimatedDeliveredAt,
  });
}
