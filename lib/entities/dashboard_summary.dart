class DashboardSummary {
  final double estimatedRevenue;
  final int ordersDeliveredThisMonth;
  final int ordersToDeliveryThisMonth;
  final List<TopSellingProductsSummary> topSellingProducts;

  DashboardSummary({
    required this.estimatedRevenue,
    required this.ordersDeliveredThisMonth,
    required this.ordersToDeliveryThisMonth,
    required this.topSellingProducts,
  });
}

class TopSellingProductsSummary {
  final int id;
  final String productName;
  final int quantitySold;

  TopSellingProductsSummary({
    required this.id,
    required this.productName,
    required this.quantitySold,
  });
}
