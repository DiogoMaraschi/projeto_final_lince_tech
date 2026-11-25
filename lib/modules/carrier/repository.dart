import 'package:dartz/dartz.dart';
import 'package:sqflite/sqflite.dart';

import '../../core/database/database_helper.dart';
import './models/carrier_model.dart';
import '../../entities/carrier.dart';
import 'carrier_failure.dart';

abstract class CarrierRepository {
  Future<Either<CarrierFailure, int>> createOrReactivate(Carrier carrier);

  Future<Either<CarrierListFailure, List<Carrier>>> getAllCarriers();

  Future<Either<CarrierFailure, int>> update(Carrier carrier);

  Future<int> softDelete(int id);

  Future<Carrier?> getById(int id);
}

class CarrierRepositoryImpl implements CarrierRepository {
  final DatabaseHelper databaseHelper;

  CarrierRepositoryImpl({required this.databaseHelper});

  static const String tableName = 'carriers';

  Future<Either<CarrierFailure, int>> createOrReactivate(
    Carrier carrier,
  ) async {
    final carrierModel = CarrierModel.fromEntity(carrier);

    try {
      final conn = await databaseHelper.database;

      return await conn.transaction<Either<CarrierFailure, int>>((txn) async {
        final existingRows = await txn.query(
          tableName,
          where: 'cnpj = ?',
          whereArgs: [carrier.cnpj],
        );

        if (existingRows.isNotEmpty) {
          final row = existingRows.first;
          final existingId = row['id'] as int;
          final isDeleted = row['deleted_at'] != null;

          if (!isDeleted) {
            return const Left(CarrierFailure.cnpjAlreadyRegistered);
          }

          await txn.update(
            tableName,
            {'deleted_at': null},
            where: 'id = ? AND deleted_at IS NOT NULL',
            whereArgs: [existingId],
          );

          return Right(existingId);
        }

        final newId = await txn.insert(tableName, carrierModel.toMap());

        return Right(newId);
      });
    } on DatabaseException catch (e) {
      if (e.isUniqueConstraintError()) {
        return const Left(CarrierFailure.cnpjAlreadyRegistered);
      }

      return const Left(CarrierFailure.saveFailed);
    }
  }

  @override
  Future<Either<CarrierListFailure, List<Carrier>>> getAllCarriers() async {
    try {
      final conn = await databaseHelper.database;

      final rows = await conn.query(tableName, where: 'deleted_at IS NULL');

      return Right(rows.map(CarrierModel.fromMap).toList());
    } on DatabaseException {
      return const Left(CarrierListFailure.carriersLoadFailed);
    }
  }

  @override
  Future<Either<CarrierFailure, int>> update(Carrier carrier) async {
    final carrierModel = CarrierModel.fromEntity(carrier);

    try {
      final conn = await databaseHelper.database;

      return await conn.transaction<Either<CarrierFailure, int>>((txn) async {
        final currentRows = await txn.query(
          tableName,
          columns: ['cnpj'],
          where: 'id = ?',
          whereArgs: [carrier.id],
          limit: 1,
        );

        if (currentRows.isEmpty) {
          return const Left(CarrierFailure.carrierNotFound);
        }

        final currentCnpj = currentRows.first['cnpj'] as String;

        if (currentCnpj != carrier.cnpj) {
          final duplicateRows = await txn.query(
            tableName,
            columns: ['id'],
            where: 'cnpj = ?',
            whereArgs: [carrier.cnpj],
            limit: 1,
          );

          if (duplicateRows.isNotEmpty) {
            return const Left(CarrierFailure.cnpjAlreadyRegistered);
          }
        }

        final updatedRows = await txn.update(
          tableName,
          carrierModel.toMap(),
          where: 'id = ?',
          whereArgs: [carrier.id],
        );

        return updatedRows > 0
            ? Right(updatedRows)
            : const Left(CarrierFailure.carrierNotFound);
      });
    } on DatabaseException catch (e) {
      if (e.isUniqueConstraintError()) {
        return const Left(CarrierFailure.cnpjAlreadyRegistered);
      }
      return const Left(CarrierFailure.saveFailed);
    }
  }

  @override
  Future<int> softDelete(int id) async {
    final conn = await databaseHelper.database;

    return conn.update(
      tableName,
      {'deleted_at': DateTime.now().toIso8601String()},
      where: 'id = ? AND deleted_at IS NULL',
      whereArgs: [id],
    );
  }

  @override
  Future<Carrier?> getById(int id) async {
    final conn = await databaseHelper.database;

    final result = await conn.query(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
    );

    return CarrierModel.fromMap(result.first);
  }
}

sealed class Result {
  final String message;

  //TODO estudar sobre
  const Result({required this.message});
}
