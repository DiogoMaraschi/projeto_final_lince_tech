import 'package:dartz/dartz.dart';

import '../../../entities/dashboard_summary.dart';
import '../dashboard_failure.dart';
import '../repository.dart';

class GetAllDashboardSummaryUsecase {
  final DashboardRepository repository;

  GetAllDashboardSummaryUsecase({required this.repository});

  Future<Either<DashboardFailure, DashboardSummary>> call() async{
    return repository.getAllDashboardSummary();
  }
}