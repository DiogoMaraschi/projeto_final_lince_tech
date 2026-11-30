import 'package:dartz/dartz.dart';

import '../../../entities/carrier.dart';
import '../carrier_failure.dart';
import '../repository.dart';

/// Loads the carriers shown in the app.
class GetAllCarriersUsecase {
  /// The carrier data store used by this use case.
  final CarrierRepository repository;

  /// Creates this use case with its data store.
  GetAllCarriersUsecase({required this.repository});

  /// Returns all carriers and any load failure.
  Future<Either<CarrierListFailure, List<Carrier>>> call() async {
    return repository.getAllCarriers();
  }
}
