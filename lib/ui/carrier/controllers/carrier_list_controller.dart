import 'package:flutter/material.dart';

import '../../../../entities/carrier.dart';
import '../../../../modules/carrier/carrier_failure.dart';
import '../../../../modules/carrier/usecases/get_all_carriers_usecase.dart';

class CarrierListController with ChangeNotifier {
  final GetAllCarriersUsecase _getAllCarriersUsecase;

  CarrierListController({required this._getAllCarriersUsecase});

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  CarrierListFailure? error;

  List<Carrier> _carriers = [];

  List<Carrier> get carriers => List.unmodifiable(_carriers);

  String _searchQuery = '';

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

  void search(String value) {
    _searchQuery = value.trim().toLowerCase();
    notifyListeners();
  }

  List<Carrier> get filteredCarriers {
    if (_searchQuery.isEmpty) return carriers;

    return _carriers.where((carrier) {
      return carrier.name.toLowerCase().contains(_searchQuery) ||
          carrier.legalName.toLowerCase().contains(_searchQuery) ||
          carrier.cnpj.contains(_searchQuery);
    }).toList();
  }
}
