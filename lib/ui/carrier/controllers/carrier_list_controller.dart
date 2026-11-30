import 'package:flutter/material.dart';

import '../../../../entities/carrier.dart';
import '../../../../modules/carrier/carrier_failure.dart';
import '../../../../modules/carrier/usecases/get_all_carriers_usecase.dart';

/// Manages the carrier list, loading state, and search.
class CarrierListController with ChangeNotifier {
  final GetAllCarriersUsecase _getAllCarriersUsecase;

  /// Creates a controller with the operation used to load carriers.
  CarrierListController({required this._getAllCarriersUsecase});

  bool _isLoading = false;

  /// Whether the carrier list is currently loading.
  bool get isLoading => _isLoading;

  /// The latest error while loading carriers.
  CarrierListFailure? error;

  List<Carrier> _carriers = [];

  /// The active carriers loaded from the database.
  List<Carrier> get carriers => List.unmodifiable(_carriers);

  String _searchQuery = '';

  /// Loads all active carriers.
  Future<void> getAllCarriers() async {
    error = null;
    _isLoading = true;
    notifyListeners();

    try {
      final result = await _getAllCarriersUsecase();

      result.fold(
        (failure) {
          error = failure;
        },
        (list) {
          _carriers = list;
        },
      );
    } on Exception catch (e) {
      debugPrint('Erro $e');
      error = CarrierListFailure.carriersLoadFailed;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Updates the text used to filter carriers.
  void search(String value) {
    _searchQuery = value.trim().toLowerCase();
    notifyListeners();
  }

  /// The carriers that match the current search text.
  List<Carrier> get filteredCarriers {
    if (_searchQuery.isEmpty) return carriers;

    return _carriers.where((carrier) {
      return carrier.name.toLowerCase().contains(_searchQuery) ||
          carrier.legalName.toLowerCase().contains(_searchQuery) ||
          carrier.cnpj.contains(_searchQuery);
    }).toList();
  }
}
