import 'package:flutter/cupertino.dart';

import '../../entities/dashboard_summary.dart';
import '../../modules/dashboard/dashboard_failure.dart';
import '../../modules/dashboard/usecases/get_all_dashboard_summary_usecase.dart';

class DashboardController with ChangeNotifier {
  final GetAllDashboardSummaryUsecase _getAllDashboardSummaryUsecase;

  DashboardController({required this._getAllDashboardSummaryUsecase});

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  DashboardFailure? error;

  DashboardSummary? dashboardSummary;

  Future<bool> getAllSummaries() async {
    _isLoading = true;
    error = null;
    notifyListeners();

    try {
      final result = await _getAllDashboardSummaryUsecase();

      return result.fold<bool>(
        (failure) {
          error = failure;
          return false;
        },
        (data) {
          dashboardSummary = data;
          return true;
        },
      );
    } on Exception catch (e) {
      debugPrint('Erro $e');
      error = DashboardFailure.loadFailed;
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
