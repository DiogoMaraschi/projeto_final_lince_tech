import 'package:dartz/dartz.dart';

import '../../../entities/carrier.dart';
import '../carrier_failure.dart';
import '../repository.dart';

class CreateCarrierUsecase {
  final CarrierRepository repository;

  CreateCarrierUsecase({required this.repository});

  Future<Either<CarrierFailure, int>> call(Carrier carrier) async {
    return repository.createOrReactivate(carrier);
  }
}
