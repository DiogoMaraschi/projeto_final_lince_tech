import '../../../entities/carrier.dart';
import '../repository.dart';

/// Finds one carrier by ID.
class GetCarrierByIdUsecase {
  /// The carrier data store used by this use case.
  final CarrierRepository repository;

  /// Creates this use case with its data store.
  GetCarrierByIdUsecase({required this.repository});

  /// Returns the carrier, or null when it is not found.
  Future<Carrier?> call(int id) async{
    return await repository.getById(id);
  }
}
