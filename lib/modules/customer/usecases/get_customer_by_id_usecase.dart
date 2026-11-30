import '../../../entities/customer/costumer.dart';
import '../repository.dart';

/// Finds one customer by ID.
class GetCustomerByIdUsecase {
  /// The customer data store used by this use case.
  final CustomerRepository repository;

  /// Creates this use case with its data store.
  GetCustomerByIdUsecase({required this.repository});

  /// Returns the customer, or null when it is not found.
  Future<Customer?> call(int id) async {
    return await repository.getById(id);
  }
}
