import 'package:dartz/dartz.dart';
import 'package:sqflite/sqflite.dart';

import '../../core/database/database_helper.dart';
import '../../entities/product.dart';
import './models/product_model.dart';
import 'product_failure.dart';

/// Defines how product data is saved and loaded.
abstract class ProductRepository {
  /// Saves a product or restores a removed one.
  Future<Either<ProductFailure, int>> createOrReactivate(Product product);

  /// Loads all active products.
  Future<Either<ProductListFailure, List<Product>>> getAllProducts();

  /// Saves changes to a product.
  Future<Either<ProductFailure, int>> update(Product product);

  /// Marks a product as removed.
  Future<int> softDelete(int id);
}

/// Saves and loads product data from the local database.
class ProductRepositoryImpl implements ProductRepository {
  /// The local database used for product data.
  final DatabaseHelper databaseHelper;

  /// Creates a product repository with its database.
  ProductRepositoryImpl({required this.databaseHelper});

  /// The database table used for products.
  static const String tableName = 'products';

  /// Saves a product or restores a matching removed product.
  @override
  Future<Either<ProductFailure, int>> createOrReactivate(
    Product product,
  ) async {
    final productModel = ProductModel.fromEntity(product);

    try {
      final conn = await databaseHelper.database;

      return await conn.transaction<Either<ProductFailure, int>>((txn) async {
        final existingRows = await txn.query(
          tableName,
          where: 'barcode = ?',
          whereArgs: [product.barcode],
        );

        if (existingRows.isNotEmpty) {
          final row = existingRows.first;
          final existingId = row['id'] as int;
          final isDeleted = row['deleted_at'] != null;

          if (!isDeleted) {
            return const Left(ProductFailure.barcodeAlreadyRegistered);
          }

          await txn.update(
            tableName,
            {'deleted_at': null},
            where: 'id = ? AND deleted_at IS NOT NULL',
            whereArgs: [existingId],
          );

          return Right(existingId);
        }

        final newId = await txn.insert(tableName, productModel.toMap());

        return Right(newId);
      });
    } on DatabaseException catch (e) {
      if (e.isUniqueConstraintError()) {
        return const Left(ProductFailure.barcodeAlreadyRegistered);
      }

      return const Left(ProductFailure.saveFailed);
    }
  }

  @override
  Future<Either<ProductListFailure, List<Product>>> getAllProducts() async {
    try {
      final conn = await databaseHelper.database;

      final rows = await conn.query(tableName, where: 'deleted_at IS NULL');

      return Right(rows.map(ProductModel.fromMap).toList());
    } on DatabaseException {
      return const Left(ProductListFailure.productsLoadFailed);
    }
  }

  @override
  Future<Either<ProductFailure, int>> update(Product product) async {
    final productModel = ProductModel.fromEntity(product);

    try {
      final conn = await databaseHelper.database;

      return await conn.transaction<Either<ProductFailure, int>>((txn) async {
        final currentRows = await txn.query(
          tableName,
          columns: ['barcode'],
          where: 'id = ?',
          whereArgs: [product.id],
          limit: 1,
        );

        if (currentRows.isEmpty) {
          return const Left(ProductFailure.productNotFound);
        }

        final currentBarcode = currentRows.first['barcode'] as String;

        if (currentBarcode != product.barcode) {
          final duplicateRows = await txn.query(
            tableName,
            columns: ['id'],
            where: 'barcode = ?',
            whereArgs: [product.barcode],
            limit: 1,
          );

          if (duplicateRows.isNotEmpty) {
            return const Left(ProductFailure.barcodeAlreadyRegistered);
          }
        }

        final updatedRows = await txn.update(
          tableName,
          productModel.toMap(),
          where: 'id = ?',
          whereArgs: [product.id],
        );

        return updatedRows > 0
            ? Right(updatedRows)
            : const Left(ProductFailure.productNotFound);
      });
    } on DatabaseException catch (e) {
      if (e.isUniqueConstraintError()) {
        return const Left(ProductFailure.barcodeAlreadyRegistered);
      }
      return const Left(ProductFailure.saveFailed);
    }
  }

  @override
  Future<int> softDelete(int id) async {
    final conn = await databaseHelper.database;

    return conn.update(
      tableName,
      {'deleted_at': DateTime.now().toIso8601String()},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
