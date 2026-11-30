import 'package:dartz/dartz.dart';

import '../../../entities/profile.dart';
import '../profile_failure.dart';
import '../repository.dart';

/// Updates the shop profile after checking its map coordinates.
class UpdateProfileUsecase {
  /// The profile data store used by this use case.
  final ProfileRepository repository;

  /// Creates this use case with its data store.
  UpdateProfileUsecase({required this.repository});

  /// Checks the coordinates, then saves the changes.
  Future<Either<ProfileFailure, int>> call(Profile profile) async {
    if (!_isValidCoordinates(profile)) {
      return const Left(ProfileFailure.profileCoordinatesMissing);
    }

    return repository.update(profile);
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
