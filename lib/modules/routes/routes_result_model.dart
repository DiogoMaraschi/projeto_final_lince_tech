/// Stores route details returned by the route service.
class RoutesResultModel {
  /// The route length in meters.
  final int distanceMeters;
  /// The route line used to draw it on the map.
  final String encodedPolyline;

  /// Creates route details.
  RoutesResultModel({
    required this.distanceMeters,
    required this.encodedPolyline,
  });
}
