import '../../../entities/dashboard_summary.dart';

/// Reads dashboard summary data from database results.
class DashboardSummaryModel extends DashboardSummary {
  /// Creates a dashboard summary model.
  DashboardSummaryModel({
    required super.estimatedRevenue,
    required super.ordersDeliveredThisMonth,
    required super.ordersToDeliveryThisMonth,
    required super.topSellingProducts,
  });

  /// Creates a dashboard summary from a database row and product list.
  factory DashboardSummaryModel.fromMap(
    Map<String, dynamic> map,
    List<TopSellingProductsSummary> items,
  ) {
    return DashboardSummaryModel(
      estimatedRevenue: map['estimated_revenue'] as double,
      ordersDeliveredThisMonth: map['orders_delivered_this_month'] as int,
      ordersToDeliveryThisMonth: map['orders_to_delivery_this_month'] as int,
      topSellingProducts: items,
    );
  }
}

/// Reads one product sales summary from a database result.
class TopSellingProductsSummaryModel extends TopSellingProductsSummary {
  /// Creates a product sales summary model.
  TopSellingProductsSummaryModel({
    required super.id,
    required super.productName,
    required super.quantitySold,
  });

  /// Creates a product sales summary from a database row.
  factory TopSellingProductsSummaryModel.fromMap(Map<String, dynamic> map) {
    return TopSellingProductsSummaryModel(
      id: map['product_id'] as int,
      productName: map['product_name'] as String,
      quantitySold: map['quantity_sold'] as int,
    );
  }
}
