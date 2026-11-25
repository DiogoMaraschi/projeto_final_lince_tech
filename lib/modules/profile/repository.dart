import 'package:dartz/dartz.dart';
import 'package:sqflite/sqflite.dart';

import '../../core/database/database_helper.dart';
import '../../entities/profile.dart';
import 'profile_failure.dart';
import 'profile_model.dart';

abstract class ProfileRepository {
  Future<Either<ProfileFailure, int>> insert(Profile profile);

  Future<Either<ProfileFailure, int>> update(Profile profile);

  Future<Either<ProfileFailure, Profile>> getProfile();
}

class ProfileRepositoryImpl implements ProfileRepository {
  final DatabaseHelper databaseHelper;

  ProfileRepositoryImpl({required this.databaseHelper});

  static const String tableName = 'profile';

  @override
  Future<Either<ProfileFailure, int>> insert(Profile profile) async {
    final profileModel = ProfileModel.fromEntity(profile);

    try {
      final conn = await databaseHelper.database;

      return await conn.transaction<Either<ProfileFailure, int>>((txn) async {
        final existingRows = await txn.query(
          tableName,
          columns: ['id'],
          limit: 1,
        );

        if (existingRows.isNotEmpty) {
          return const Left(ProfileFailure.profileAlreadyRegistered);
        }

        final profileId = await txn.insert(tableName, profileModel.toMap());

        return Right(profileId);
      });
    } on DatabaseException {
      return const Left(ProfileFailure.saveFailed);
    }
  }

  @override
  Future<Either<ProfileFailure, int>> update(Profile profile) async {
    final profileModel = ProfileModel.fromEntity(profile);

    try {
      final conn = await databaseHelper.database;

      final row = await conn.update(
        tableName,
        profileModel.toMap(),
        where: 'id = ?',
        whereArgs: [profile.id],
      );

      if (row == 0) {
        return const Left(ProfileFailure.profileNotFound);
      }

      return Right(row);
    } on DatabaseException {
      return const Left(ProfileFailure.saveFailed);
    }
  }

  @override
  Future<Either<ProfileFailure, Profile>> getProfile() async {
    try {
      final conn = await databaseHelper.database;
      final result = await conn.query(tableName, limit: 1);

      if (result.isEmpty) {
        return const Left(ProfileFailure.profileNotFound);
      }

      return Right(ProfileModel.fromMap(result.first));
    } on DatabaseException {
      return const Left(ProfileFailure.loadFailed);
    }
  }
}
