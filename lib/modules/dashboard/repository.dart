import 'package:dartz/dartz.dart';
import 'package:sqflite/sqflite.dart';

import '../../core/database/database_helper.dart';
import '../../entities/dashboard_summary.dart';
import 'dashboard_failure.dart';
import 'models/dashboard_summary_model.dart';

/// Defines how dashboard data is loaded.
abstract class DashboardRepository {
  /// Loads the summary shown on the dashboard.
  Future<Either<DashboardFailure, DashboardSummary>> getAllDashboardSummary();
}

/// Loads dashboard data from the local database.
class DashboardRepositoryImpl implements DashboardRepository {
  /// The local database used for dashboard data.
  final DatabaseHelper _databaseHelper;

  /// Creates a dashboard repository with its database.
  DashboardRepositoryImpl({required this._databaseHelper});

  @override
  Future<Either<DashboardFailure, DashboardSummary>>
  getAllDashboardSummary() async {
    try {
      final conn = await _databaseHelper.database;

      final now = DateTime.now();
      final startOfMonth = DateTime(now.year, now.month).toIso8601String();
      final startOfNextMonth = DateTime(
        now.year,
        now.month + 1,
      ).toIso8601String();

      final deliveredOrdersRows = await conn.rawQuery(
        '''
      SELECT COUNT(*) AS total
      FROM orders
      WHERE deleted_at IS NULL
        AND delivered_at IS NOT NULL
        AND date(delivered_at) >= date(?)
        AND date(delivered_at) < date(?)
      ''',
        [startOfMonth, startOfNextMonth],
      );

      final pendingOrdersRows = await conn.rawQuery(
        '''
      SELECT COUNT(*) AS total
      FROM orders
      WHERE deleted_at IS NULL
        AND delivered_at IS NULL
        AND date(estimated_delivery_at) >= date(?)
        AND date(estimated_delivery_at) < date(?)
      ''',
        [startOfMonth, startOfNextMonth],
      );

      final estimatedRevenueRows = await conn.rawQuery(
        '''
  SELECT
    COALESCE(
      (
        SELECT SUM(oi.unit_price * oi.quantity - oi.discount_amount)
        FROM order_items oi
        JOIN orders o ON o.id = oi.order_id
        WHERE o.deleted_at IS NULL
          AND date(COALESCE(o.delivered_at, o.estimated_delivery_at))
              >= date(?)
          AND date(COALESCE(o.delivered_at, o.estimated_delivery_at))
              < date(?)
      ),
      0
    )
    +
    COALESCE(
      (
        SELECT SUM(o.freight + o.additional_fee)
        FROM orders o
        WHERE o.deleted_at IS NULL
          AND date(COALESCE(o.delivered_at, o.estimated_delivery_at))
              >= date(?)
          AND date(COALESCE(o.delivered_at, o.estimated_delivery_at))
              < date(?)
      ),
      0
    ) AS estimated_revenue
  ''',
        [
          startOfMonth,
          startOfNextMonth,
          startOfMonth,
          startOfNextMonth,
        ],
      );

      final estimatedRevenue =
          (estimatedRevenueRows.first['estimated_revenue'] as num).toDouble();

      final topProductsRows = await conn.rawQuery('''
      SELECT
        p.id AS product_id,
        p.name AS product_name,
        SUM(oi.quantity) AS quantity_sold
      FROM order_items oi
      JOIN orders o ON o.id = oi.order_id
      JOIN products p ON p.id = oi.product_id
      WHERE o.deleted_at IS NULL
      GROUP BY p.id, p.name
      ORDER BY quantity_sold DESC
      LIMIT 5
      ''');

      final summaryMap = <String, dynamic>{
        'estimated_revenue': estimatedRevenue,
        'orders_delivered_this_month':
            (deliveredOrdersRows.first['total'] as num).toInt(),
        'orders_to_delivery_this_month':
            (pendingOrdersRows.first['total'] as num).toInt(),
      };

      final topProducts = topProductsRows
          .map(TopSellingProductsSummaryModel.fromMap)
          .toList();


      final summary = DashboardSummaryModel.fromMap(summaryMap, topProducts);

      return Right(summary);
    } on DatabaseException {
      return const Left(DashboardFailure.loadFailed);
    }
  }
}
