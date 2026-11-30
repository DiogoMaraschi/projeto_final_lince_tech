import 'package:geocoding/geocoding.dart';

/// Finds map coordinates using the geocoding package.
class GeocodingDatasource {
  /// The geocoding client used by this data source.
  final Geocoding geocoding;

  /// Creates a geocoding data source.
  GeocodingDatasource({required this.geocoding});

  /// Finds the first map location for an address.
  Future<Location> getLocationByAddress(
    String street,
    String city,
    String number,
  ) async {
    List<Location> locations = await geocoding.locationFromAddress('''
      $street $number, $city
      ''');
    return locations.first;
  }
}
