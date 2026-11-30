import '../../../entities/order/order.dart';
import '../../../entities/order/order_item.dart';
import '../../../entities/order/payment_type.dart';

/// Adds database fields and conversions to [Order].
class OrderModel extends Order {
  /// The date the order was removed, if removed.
  final String? deletedAt;

  /// Creates an order model.
  OrderModel({
    super.id,
    required super.customerId,
    required super.carrierId,
    required super.paymentItem,
    required super.freight,
    super.paymentNotes,
    super.generalNotes,
    required super.createdAt,
    required super.items,
    super.deliveredAt,
    super.estimatedDeliveredAt,
    this.deletedAt,
  });

  /// Creates an order model from an order row and its items.
  factory OrderModel.fromMap({
    required Map<String, dynamic> orderMap,
    required List<OrderItem> items,
  }) {
    return OrderModel(
      id: orderMap['id'] as int?,
      customerId: orderMap['customer_id'] as int,
      carrierId: orderMap['carrier_id'] as int,
      paymentItem: PaymentItem(
        paymentType: PaymentType.fromDatabaseValue(
          orderMap['payment_method'] as String,
        ),
        installments: orderMap['installments'] as int,
        additionalFee: (orderMap['additional_fee'] as num).toDouble(),
      ),
      freight: (orderMap['freight'] as num).toDouble(),
      paymentNotes: orderMap['payment_notes'] as String?,
      generalNotes: orderMap['general_notes'] as String?,
      createdAt: orderMap['created_at'] as String,
      deletedAt: orderMap['deleted_at'] as String?,
      items: items,
      deliveredAt: orderMap['delivered_at'] as String?,
      estimatedDeliveredAt: orderMap['estimated_delivery_at'] as String?,
    );
  }

  /// Creates an order model from an [Order].
  factory OrderModel.fromEntity(Order order) {
    return OrderModel(
      id: order.id,
      customerId: order.customerId,
      carrierId: order.carrierId,
      paymentItem: order.paymentItem,
      freight: order.freight,
      paymentNotes: order.paymentNotes,
      generalNotes: order.generalNotes,
      createdAt: order.createdAt,
      items: order.items,
      deliveredAt: order.deliveredAt,
      estimatedDeliveredAt: order.estimatedDeliveredAt,
    );
  }

  /// Converts this order model to values for the database.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customer_id': customerId,
      'carrier_id': carrierId,
      'payment_method': paymentItem.paymentType.databaseValue,
      'installments': paymentItem.installments,
      'additional_fee': paymentItem.additionalFee,
      'freight': freight,
      'payment_notes': paymentNotes,
      'general_notes': generalNotes,
      'created_at': createdAt,
      'estimated_delivery_at': estimatedDeliveredAt,
      'delivered_at': deliveredAt,
    };
  }
}
