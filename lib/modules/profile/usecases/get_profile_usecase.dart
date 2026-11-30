import 'package:dartz/dartz.dart';

import '../../../entities/profile.dart';
import '../profile_failure.dart';
import '../repository.dart';

/// Loads the shop profile.
class GetProfileUsecase {
  /// The profile data store used by this use case.
  final ProfileRepository repository;

  /// Creates this use case with its data store.
  GetProfileUsecase({required this.repository});

  /// Returns the profile and any load failure.
  Future<Either<ProfileFailure, Profile>> call() async {
    return repository.getProfile();
  }
}
