import 'package:dartz/dartz.dart';

import '../../../entities/dashboard_summary.dart';
import '../dashboard_failure.dart';
import '../repository.dart';

/// Loads the numbers and product list shown on the dashboard.
class GetAllDashboardSummaryUsecase {
  /// The dashboard data store used by this use case.
  final DashboardRepository repository;

  /// Creates this use case with its data store.
  GetAllDashboardSummaryUsecase({required this.repository});

  /// Returns the dashboard summary and any load failure.
  Future<Either<DashboardFailure, DashboardSummary>> call() async{
    return repository.getAllDashboardSummary();
  }
}
