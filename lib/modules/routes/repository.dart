import 'package:flutter/cupertino.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';

import '../../entities/route_result.dart';
import 'datasources/routes_datasource.dart';

/// Defines how driving routes are loaded.
abstract class RoutesRepository {
  /// Loads a route between two map locations.
  Future<RouteResult> getDrivingRoute(
    double originLatitude,
    double originLongitude,
    double destinationLatitude,
    double destinationLongitude,
  );
}

/// Converts route service data into map points used by the app.
class RoutesRepositoryImpl implements RoutesRepository {
  /// The service used to load route data.
  final RoutesDatasource routesDatasource;

  /// Creates a route repository with its data source.
  RoutesRepositoryImpl({required this.routesDatasource});

  @override
  Future<RouteResult> getDrivingRoute(
    double originLatitude,
    double originLongitude,
    double destinationLatitude,
    double destinationLongitude,
  ) async {
    try {
      final result = await routesDatasource.getDrivingRoute(
        originLatitude: originLatitude,
        originLongitude: originLongitude,
        destinationLatitude: destinationLatitude,
        destinationLongitude: destinationLongitude,
      );

      final points = PolylinePoints.decodePolyline(
        result.encodedPolyline,
      ).map((point) => GeoPoint(point.latitude, point.longitude)).toList();

      return RouteResult(distanceMeters: result.distanceMeters, points: points);

    } catch (e) {
      debugPrint('Não foi possível retornar dados $e');
      rethrow;
    }
  }
}
