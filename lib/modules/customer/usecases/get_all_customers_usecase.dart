import 'package:dartz/dartz.dart';

import '../../../entities/customer/costumer.dart';
import '../customer_failure.dart';
import '../repository.dart';

/// Loads the customers shown in the app.
class GetAllCustomersUsecase {
  /// The customer data store used by this use case.
  final CustomerRepository repository;

  /// Creates this use case with its data store.
  GetAllCustomersUsecase({required this.repository});

  /// Returns all customers and any load failure.
  Future<Either<CustomerListFailure, List<Customer>>> call() async {
    return await repository.getAllCustomers();
  }
}
