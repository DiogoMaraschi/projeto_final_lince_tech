import '../../../entities/order/order_summary.dart';
import '../../../entities/order/payment_type.dart';

class OrderSummaryModel extends OrderSummary {
  OrderSummaryModel({
    required super.id,
    required super.customerName,
    required super.paymentItem,
    required super.createdAt,
    required super.productsCount,
    required super.total,
    super.deliveredAt,
    super.estimatedDeliveredAt,
  });

  factory OrderSummaryModel.fromMap(Map<String, dynamic> map) {
    return OrderSummaryModel(
      id: map['order_id'] as int,
      customerName: map['customer_name'] as String,
      paymentItem: PaymentItem(
        paymentType: PaymentType.fromDatabaseValue(
          map['payment_method'] as String,
        ),
        installments: map['installments'] as int,
      ),
        createdAt: map['created_at'] as String,
      productsCount: map['products_count'] as int,
      total: (map['total'] as num).toDouble(),
      deliveredAt: map['delivered_at'] as String?,
      estimatedDeliveredAt: map['estimated_delivery_at'] as String?
    );
  }
}
