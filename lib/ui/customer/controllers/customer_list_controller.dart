import 'package:flutter/cupertino.dart';

import '../../../entities/customer/costumer.dart';
import '../../../modules/customer/customer_failure.dart';
import '../../../modules/customer/usecases/get_all_customers_usecase.dart';

/// Manages the customer list, loading state, and search.
class CustomerListController with ChangeNotifier {
  final GetAllCustomersUsecase _getAllCustomersUsecase;

  /// Creates a controller with the operation used to load customers.
  CustomerListController({required this._getAllCustomersUsecase});

  bool _isLoading = false;
  List<Customer> _customers = [];

  /// The latest error while loading customers.
  CustomerListFailure? error;

  /// Whether the customer list is currently loading.
  bool get isLoading => _isLoading;

  /// The active customers loaded from the database.
  List<Customer> get customers => List.unmodifiable(_customers);

  String _searchQuery = '';

  /// Loads all active customers.
  Future<void> getAllCustomers() async {
    error = null;
    _isLoading = true;
    notifyListeners();

    try {
      final result = await _getAllCustomersUsecase();

      result.fold(
        (failure) {
          error = failure;
        },
        (list) {
          _customers = list;
          error = null;
        },
      );
    }on Exception catch (e) {
      debugPrint('Erro $e');
      error = CustomerListFailure.customersLoadFailed;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Updates the text used to filter customers.
  void search(String value) {
    _searchQuery = value.trim().toLowerCase();
    notifyListeners();
  }

  /// The customers that match the current search text.
  List<Customer> get filteredCustomers {
    if (_searchQuery.isEmpty) return customers;

    return _customers.where((customer) {
      return customer.name.toLowerCase().contains(_searchQuery) ||
          customer.legalName.toLowerCase().contains(_searchQuery) ||
          customer.cnpj.contains(_searchQuery);
    }).toList();
  }
}
