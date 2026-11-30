import 'package:flutter/cupertino.dart';

import '../../entities/dashboard_summary.dart';
import '../../modules/dashboard/dashboard_failure.dart';
import '../../modules/dashboard/usecases/get_all_dashboard_summary_usecase.dart';

/// Manages the data shown on the dashboard.
class DashboardController with ChangeNotifier {
  final GetAllDashboardSummaryUsecase _getAllDashboardSummaryUsecase;

  /// Creates a controller with the operation used to load dashboard data.
  DashboardController({required this._getAllDashboardSummaryUsecase});

  bool _isLoading = false;

  /// Whether the dashboard data is currently loading.
  bool get isLoading => _isLoading;

  /// The latest error while loading the dashboard.
  DashboardFailure? error;

  /// The data currently shown on the dashboard.
  DashboardSummary? dashboardSummary;

  /// Loads the dashboard summary and reports whether it succeeded.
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
