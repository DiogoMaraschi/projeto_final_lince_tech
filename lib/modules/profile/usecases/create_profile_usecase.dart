import 'package:dartz/dartz.dart';

import '../../../entities/profile.dart';
import '../profile_failure.dart';
import '../repository.dart';

class CreateProfileUsecase {
  final ProfileRepository repository;

  CreateProfileUsecase({required this.repository});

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
