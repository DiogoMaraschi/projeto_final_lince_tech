import 'order_item.dart';
import 'payment_type.dart';

/// Stores the details of an order.
class Order {
  /// The order's database ID, when saved.
  final int? id;
  /// The ID of the customer who placed the order.
  final int customerId;
  /// The ID of the carrier selected for delivery.
  final int carrierId;
  /// The payment method, installments, and extra fee.
  final PaymentItem paymentItem;
  /// The delivery price.
  final double freight;
  /// Payment details shown on the order receipt, if provided.
  final String? paymentNotes;
  /// Internal notes about the order, if provided.
  final String? generalNotes;
  /// The date and time the order was created.
  final String createdAt;
  /// The date and time the order was delivered, if delivered.
  final String? deliveredAt;
  /// The expected delivery date, if available.
  final String? estimatedDeliveredAt;
  /// The products included in the order.
  final List<OrderItem> items;

  /// Creates an order with the given details.
  Order({
    this.id,
    required this.customerId,
    required this.carrierId,
    required this.paymentItem,
    required this.freight,
    this.paymentNotes,
    this.generalNotes,
    required this.createdAt,
    required this.items,
    this.deliveredAt,
    this.estimatedDeliveredAt,
  });
}
