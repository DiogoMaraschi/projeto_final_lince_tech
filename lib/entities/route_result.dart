/// Stores a point on the map.
class GeoPoint {
  /// The point's latitude.
  final double latitude;
  /// The point's longitude.
  final double longitude;

  /// Creates a map point.
  const GeoPoint(this.latitude, this.longitude);
}

/// Stores the distance and map points for a route.
class RouteResult {
  /// The route length in meters.
  final int distanceMeters;
  /// The points that draw the route on the map.
  final List<GeoPoint> points;

  /// Creates a route result.
  const RouteResult({
    required this.distanceMeters,
    required this.points,
  });
}
