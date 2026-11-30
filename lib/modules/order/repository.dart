import 'package:dartz/dartz.dart' hide Order;
import 'package:sqflite/sqflite.dart';

import '../../core/database/database_helper.dart';
import '../../entities/order/order.dart';
import '../../entities/order/order_edit_data.dart';
import '../../entities/order/order_summary.dart';
import '../carrier/models/carrier_model.dart';
import '../customer/models/customer_model.dart';
import '../product/models/product_model.dart';
import 'models/order_item_model.dart';
import 'models/order_model.dart';
import 'models/order_summary_model.dart';
import 'order_failure.dart';

/// Defines how order data is saved and loaded.
abstract class OrderRepository {
  /// Saves a new order.
  Future<Either<OrderFailure, int>> insert(Order order);

  /// Loads the order summaries shown in the list.
  Future<Either<OrderSummaryFailure, List<OrderSummary>>>
  getAllOrderSummaries();

  /// Loads an order and its related details for editing.
  Future<OrderEditData?> getOrderForEditing(int orderId);

  /// Saves changes to an order.
  Future<Either<OrderFailure, int>> update(int orderId, Order order);

  /// Marks an order as removed.
  Future<int> softDelete(int orderId);

  /// Marks an order as delivered.
  Future<Either<OrderDeliveryFailure, int>> makeOrderDelivered(int id);
}

/// Saves and loads order data from the local database.
class OrderRepositoryImpl implements OrderRepository {
  /// The local database used for order data.
  final DatabaseHelper databaseHelper;

  /// Creates an order repository with its database.
  OrderRepositoryImpl({required this.databaseHelper});

  /// The database table used for orders.
  static const String tableName = 'orders';

  @override
  Future<Either<OrderFailure, int>> insert(Order order) async {
    final orderModel = OrderModel.fromEntity(order);

    try {
      final conn = await databaseHelper.database;

      return await conn.transaction((txn) async {
        final orderId = await txn.insert('orders', orderModel.toMap());

        for (final item in order.items) {
          final itemModel = OrderItemModel.fromEntity(item);

          await txn.insert('order_items', itemModel.toMap(orderId));
        }

        return Right(orderId);
      });
    } on DatabaseException {
      return const Left(OrderFailure.saveFailed);
    }
  }

  @override
  Future<Either<OrderSummaryFailure, List<OrderSummary>>>
  getAllOrderSummaries() async {
    try {
      final conn = await databaseHelper.database;

      final rows = await conn.rawQuery('''
    SELECT
      o.id AS order_id,
      c.name AS customer_name,
      o.payment_method,
      o.installments,
      o.created_at,
      o.delivered_at,
      o.estimated_delivery_at,
      COUNT(oi.id) AS products_count,
      COALESCE(
        SUM(oi.unit_price * oi.quantity - oi.discount_amount),
        0
      ) + o.freight + o.additional_fee AS total
    FROM orders o
    JOIN customers c ON c.id = o.customer_id
    LEFT JOIN order_items oi ON oi.order_id = o.id
    WHERE o.deleted_at IS NULL
    GROUP BY
      o.id
    ORDER BY o.created_at DESC, o.id DESC
  ''');

      return Right(rows.map<OrderSummary>(OrderSummaryModel.fromMap).toList());
    } on DatabaseException {
      return const Left(OrderSummaryFailure.orderSummariesLoadFailed);
    }
  }

  @override
  Future<OrderEditData?> getOrderForEditing(int orderId) async {
    final conn = await databaseHelper.database;

    final result = await conn.query(
      tableName,
      where: 'id = ? AND deleted_at IS NULL',
      whereArgs: [orderId],
    );

    if (result.isEmpty) return null;

    final orderMap = result.first;
    final customerId = orderMap['customer_id'] as int;
    final carrierId = orderMap['carrier_id'] as int;

    final customerMaps = await conn.query(
      'customers',
      where: 'id = ?',
      whereArgs: [customerId],
    );

    final carrierMaps = await conn.query(
      'carriers',
      where: 'id = ?',
      whereArgs: [carrierId],
    );

    if (carrierMaps.isEmpty || customerMaps.isEmpty) {
      throw StateError(
        'O pedido referencia um cliente ou transportadora inexistente',
      );
    }

    final itemMaps = await conn.rawQuery(
      '''
    SELECT
      oi.id AS item_id,
      oi.order_id AS item_order_id,
      oi.quantity AS item_quantity,
      oi.unit_price AS item_unit_price,
      oi.discount_percent AS item_discount_percent,
      p.id AS product_id,
      p.name AS product_name,
      p.barcode AS product_barcode,
      p.description AS product_description,
      p.brand AS product_brand,
      p.image_path AS product_image_path,
      p.sale_price AS product_sale_price
    FROM order_items oi
    JOIN products p ON p.id = oi.product_id
    WHERE oi.order_id = ?
    ORDER BY oi.id ASC
    ''',
      [orderId],
    );

    final items = itemMaps.map((map) {
      final product = ProductModel(
        id: map['product_id'] as int,
        name: map['product_name'] as String,
        barcode: map['product_barcode'] as String,
        description: map['product_description'] as String?,
        brand: map['product_brand'] as String,
        imagePath: map['product_image_path'] as String?,
        salePrice: (map['product_sale_price'] as num).toDouble(),
      );

      return OrderItemModel(
        id: map['item_id'] as int,
        order_id: map['item_order_id'] as int,
        product: product,
        quantity: map['item_quantity'] as int,
        unitPrice: (map['item_unit_price'] as num).toDouble(),
        discountPercent: (map['item_discount_percent'] as num).toDouble(),
      );
    }).toList();

    final order = OrderModel.fromMap(orderMap: orderMap, items: items);
    final customer = CustomerModel.fromMap(customerMaps.first);
    final carrier = CarrierModel.fromMap(carrierMaps.first);

    return OrderEditData(order: order, customer: customer, carrier: carrier);
  }

  @override
  Future<Either<OrderFailure, int>> update(int orderId, Order order) async {
    final orderModel = OrderModel.fromEntity(order);

    try {
      final conn = await databaseHelper.database;

      return await conn.transaction((txn) async {
        final updatedRows = await txn.update(
          'orders',
          orderModel.toMap(),
          where: 'id = ? AND deleted_at IS NULL AND delivered_at IS NULL',
          whereArgs: [orderId],
        );

        if (updatedRows == 0) return Right(0);

        await txn.delete(
          'order_items',
          where: 'order_id = ?',
          whereArgs: [orderId],
        );

        for (final item in order.items) {
          final itemModel = OrderItemModel.fromEntity(item);

          await txn.insert('order_items', itemModel.toMap(orderId));
        }

        return Right(updatedRows);
      });
    } on DatabaseException {
      return const Left(OrderFailure.saveFailed);
    }
  }

  @override
  Future<int> softDelete(int orderId) async {
    final conn = await databaseHelper.database;

    return conn.update(
      'orders',
      {'deleted_at': DateTime.now().toIso8601String()},
      where: 'id = ? AND deleted_at IS NULL',
      whereArgs: [orderId],
    );
  }

  @override
  Future<Either<OrderDeliveryFailure, int>> makeOrderDelivered(int id) async {
    try {
      final conn = await databaseHelper.database;

      final rowsUpdated = await conn.update(
        tableName,
        {'delivered_at': DateTime.now().toIso8601String()},
        where: 'id = ? AND delivered_at IS NULL AND deleted_at IS NULL',
        whereArgs: [id],
      );

      if (rowsUpdated > 0) {
        return Right(rowsUpdated);
      }

      final existingOrder = await conn.query(
        tableName,
        columns: ['id'],
        where: 'id = ? AND deleted_at IS NULL',
        whereArgs: [id],
      );

      if (existingOrder.isEmpty) {
        return const Left(OrderDeliveryFailure.orderNotFound);
      }

      return const Left(OrderDeliveryFailure.alreadyDelivered);

    } on DatabaseException {
      return const Left(OrderDeliveryFailure.saveFailed);
    }
  }
}
