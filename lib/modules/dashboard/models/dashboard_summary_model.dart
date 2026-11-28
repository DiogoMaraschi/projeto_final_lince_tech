import '../../../entities/dashboard_summary.dart';

class DashboardSummaryModel extends DashboardSummary {
  DashboardSummaryModel({
    required super.estimatedRevenue,
    required super.ordersDeliveredThisMonth,
    required super.ordersToDeliveryThisMonth,
    required super.topSellingProducts,
  });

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

class TopSellingProductsSummaryModel extends TopSellingProductsSummary {
  TopSellingProductsSummaryModel({
    required super.id,
    required super.productName,
    required super.quantitySold,
  });

  factory TopSellingProductsSummaryModel.fromMap(Map<String, dynamic> map) {
    return TopSellingProductsSummaryModel(
      id: map['product_id'] as int,
      productName: map['product_name'] as String,
      quantitySold: map['quantity_sold'] as int,
    );
  }
}
