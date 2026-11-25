import 'package:dartz/dartz.dart';

import '../../../entities/profile.dart';
import '../profile_failure.dart';
import '../repository.dart';

class GetProfileUsecase {
  final ProfileRepository repository;

  GetProfileUsecase({required this.repository});

  Future<Either<ProfileFailure, Profile>> call() async {
    return repository.getProfile();
  }
}
