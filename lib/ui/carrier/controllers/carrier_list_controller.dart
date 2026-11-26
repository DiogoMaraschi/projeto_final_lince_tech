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
}
