import 'package:dartz/dartz.dart';

import '../../../entities/carrier.dart';
import '../carrier_failure.dart';
import '../repository.dart';

class GetAllCarriersUsecase {
  final CarrierRepository repository;

  GetAllCarriersUsecase({required this.repository});

  Future<Either<CarrierListFailure, List<Carrier>>> call() async {
    return repository.getAllCarriers();
  }
}
