import 'package:dartz/dartz.dart';

import '../../../entities/customer/costumer.dart';
import '../customer_failure.dart';
import '../repository.dart';

/// Updates a customer's details.
class UpdateCustomerUsecase {
  /// The customer data store used by this use case.
  final CustomerRepository repository;

  /// Creates this use case with its data store.
  UpdateCustomerUsecase({required this.repository});

  /// Saves the updated customer and returns the result.
  Future<Either<CustomerFailure, int>> call (Customer customer) async{
    return await repository.update(customer);
  }

}
