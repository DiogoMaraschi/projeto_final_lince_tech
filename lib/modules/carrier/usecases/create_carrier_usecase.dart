import 'package:dartz/dartz.dart';

import '../../../entities/carrier.dart';
import '../carrier_failure.dart';
import '../repository.dart';

/// Creates a carrier or restores a removed carrier.
class CreateCarrierUsecase {
  /// The carrier data store used by this use case.
  final CarrierRepository repository;

  /// Creates this use case with its data store.
  CreateCarrierUsecase({required this.repository});

  /// Saves the carrier and returns the result.
  Future<Either<CarrierFailure, int>> call(Carrier carrier) async {
    return repository.createOrReactivate(carrier);
  }
}
