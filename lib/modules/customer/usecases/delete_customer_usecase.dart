import '../repository.dart';

/// Removes a customer from the active customer list.
class DeleteCustomerUsecase {
  /// The customer data store used by this use case.
  final CustomerRepository repository;

  /// Creates this use case with its data store.
  DeleteCustomerUsecase({required this.repository});

  /// Removes the customer with the given ID.
  Future<int> call (int id) async{
    return await repository.softDelete(id);
  }

}
