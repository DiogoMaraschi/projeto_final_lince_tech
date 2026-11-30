import '../repository.dart';

/// Removes a carrier from the active carrier list.
class DeleteCarrierUsecase {
  /// The carrier data store used by this use case.
  final CarrierRepository repository;

  /// Creates this use case with its data store.
  DeleteCarrierUsecase({required this.repository});

  /// Removes the carrier with the given ID.
  Future<int> call(int id) async {
    return await repository.softDelete(id);
  }
}
