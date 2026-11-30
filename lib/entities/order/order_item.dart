import '../product.dart';

/// Stores one product and its price details in an order.
class OrderItem {
  /// The order item's database ID, when saved.
  final int? id;
  /// The ID of the order this item belongs to.
  final int? order_id;
  /// The product included in the order.
  final Product product;
  /// The number of units ordered.
  final int quantity;
  /// The price of one unit.
  final double unitPrice;
  /// The discount percentage for this item.
  final double discountPercent;

  /// Creates an order item.
  const OrderItem({
    this.id,
    this.order_id,
    required this.product,
    required this.quantity,
    required this.unitPrice,
    this.discountPercent = 0,
  });

  /// The discount amount for this item.
  double get discountAmount =>
      subtotal * discountPercent.clamp(0, 100) / 100;

  /// The price before the discount is applied.
  double get subtotal => unitPrice * quantity;
  /// The price after the discount is applied.
  double get total => subtotal - discountAmount;

  /// Returns this item with the supplied values changed.
  OrderItem copyWith({
    int? id,
    int? quantity,
    double? discountPercent,
  }) {
    return OrderItem(
      id: id ?? this.id,
      product: product,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice,
      discountPercent: discountPercent ?? this.discountPercent,
    );
  }
}
