import '../../../entities/route_result.dart';
import '../repository.dart';

/// Finds a driving route between two map locations.
class GetDrivingRouteUsecase {
  /// The route service used by this use case.
  final RoutesRepository repository;

  /// Creates this use case with its route service.
  GetDrivingRouteUsecase({required this.repository});

  /// Returns the route from the origin to the destination.
  Future<RouteResult> call({
    required double originLatitude,
    required double originLongitude,
    required double destinationLatitude,
    required double destinationLongitude,
  }) {
    return repository.getDrivingRoute(
      originLatitude,
      originLongitude,
      destinationLatitude,
      destinationLongitude,
    );
  }
}
