import 'package:dartz/dartz.dart';

import '../../../entities/profile.dart';
import '../profile_failure.dart';
import '../repository.dart';

/// Creates the shop profile after checking its map coordinates.
class CreateProfileUsecase {
  /// The profile data store used by this use case.
  final ProfileRepository repository;

  /// Creates this use case with its data store.
  CreateProfileUsecase({required this.repository});

  /// Checks the coordinates, then saves the profile.
  Future<Either<ProfileFailure, int>> call(Profile profile) async {
    if (!_isValidCoordinates(profile)) {
      return const Left(ProfileFailure.profileCoordinatesMissing);
    }

    return repository.insert(profile);
  }

  bool _isValidCoordinates(Profile? profile) {
    if (profile == null) return false;

    return profile.latitude.isFinite &&
        profile.longitude.isFinite &&
        profile.latitude >= -90 &&
        profile.latitude <= 90 &&
        profile.longitude >= -180 &&
        profile.longitude <= 180;
  }
}
