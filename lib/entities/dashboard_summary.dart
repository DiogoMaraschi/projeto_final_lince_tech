/// Stores the numbers shown on the dashboard.
class DashboardSummary {
  /// The estimated revenue for the selected period.
  final double estimatedRevenue;
  /// The number of orders delivered this month.
  final int ordersDeliveredThisMonth;
  /// The number of orders expected this month.
  final int ordersToDeliveryThisMonth;
  /// The products with the highest sales.
  final List<TopSellingProductsSummary> topSellingProducts;

  /// Creates a dashboard summary.
  DashboardSummary({
    required this.estimatedRevenue,
    required this.ordersDeliveredThisMonth,
    required this.ordersToDeliveryThisMonth,
    required this.topSellingProducts,
  });
}

/// Stores the sales count for one product.
class TopSellingProductsSummary {
  /// The product's ID.
  final int id;
  /// The product's name.
  final String productName;
  /// The number of units sold.
  final int quantitySold;

  /// Creates a product sales summary.
  TopSellingProductsSummary({
    required this.id,
    required this.productName,
    required this.quantitySold,
  });
}
