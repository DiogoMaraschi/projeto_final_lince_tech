import 'payment_type.dart';

class OrderSummary {
  int id;
  String customerName;
  String createdAt;
  int productsCount;
  PaymentItem paymentItem;
  double total;
  final String? deliveredAt;
  final String? estimatedDeliveredAt;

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
