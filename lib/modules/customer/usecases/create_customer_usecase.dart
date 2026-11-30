import 'package:dartz/dartz.dart';

import '../../../entities/customer/costumer.dart';
import '../customer_failure.dart';
import '../repository.dart';

/// Creates a customer or restores a removed customer.
class CreateCustomerUsecase {
  /// The customer data store used by this use case.
  final CustomerRepository repository;

  /// Creates this use case with its data store.
  CreateCustomerUsecase({required this.repository});

  /// Saves the customer and returns the result.
  Future<Either<CustomerFailure, int>> call(Customer customer) async {
    return await repository.createOrReactivate(customer);
  }
}
