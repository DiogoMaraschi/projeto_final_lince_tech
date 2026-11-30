import 'package:dartz/dartz.dart';
import 'package:sqflite/sqflite.dart';

import '../../core/database/database_helper.dart';
import '../../entities/profile.dart';
import 'profile_failure.dart';
import 'profile_model.dart';

/// Defines how the shop profile is saved and loaded.
abstract class ProfileRepository {
  /// Saves a new profile.
  Future<Either<ProfileFailure, int>> insert(Profile profile);

  /// Saves changes to the profile.
  Future<Either<ProfileFailure, int>> update(Profile profile);

  /// Loads the shop profile.
  Future<Either<ProfileFailure, Profile>> getProfile();
}

/// Saves and loads the shop profile from the local database.
class ProfileRepositoryImpl implements ProfileRepository {
  /// The local database used for the profile.
  final DatabaseHelper databaseHelper;

  /// Creates a profile repository with its database.
  ProfileRepositoryImpl({required this.databaseHelper});

  /// The database table used for the profile.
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
