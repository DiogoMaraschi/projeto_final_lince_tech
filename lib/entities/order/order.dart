import 'order_item.dart';
import 'payment_type.dart';

class Order {
  final int? id;
  final int customerId;
  final int carrierId;
  final PaymentItem paymentItem;
  final double freight;
  final String? paymentNotes;
  final String? generalNotes;
  final String createdAt;
  final String? deliveredAt;
  final String? estimatedDeliveredAt;
  final List<OrderItem> items;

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
