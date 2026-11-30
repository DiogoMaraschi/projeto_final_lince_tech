import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';

import '../../entities/address.dart';
import './datasources/brasil_api_datasource.dart';
import './datasources/viacep_api_datasource.dart';
import 'datasources/geocoding_datasource.dart';

/// Defines how address and map location data is loaded.
abstract class AddressRepository {
  /// Loads an address by postal code.
  Future<Address> getByZipcode(String zipcode);
  /// Finds the map location for an address.
  Future<Location?> getLocationByAddress(
    String street,
    String city,
    String number,
  );
}

/// Loads address and location data from external services.
class AddressRepositoryImpl implements AddressRepository {
  /// The first postal code service to try.
  final BrasilApiDatasource brasilApiDatasource;
  /// The backup postal code service.
  final ViacepApiDatasource viacepApiDatasource;
  /// The service that finds map coordinates.
  final GeocodingDatasource geocodingDatasource;

  /// Creates an address repository with its data sources.
  AddressRepositoryImpl({
    required this.brasilApiDatasource,
    required this.viacepApiDatasource,
    required this.geocodingDatasource
  });

  @override
  Future<Address> getByZipcode(String zipcode) async {
    try {
      return await brasilApiDatasource.getByZipcode(zipcode);
    } catch (error) {
      debugPrint('Brasil API failed: $error');
      return viacepApiDatasource.getByZipcode(zipcode);
    }
  }

  @override
  Future<Location?> getLocationByAddress(String street, String city, String number) async{
    try {
      return await geocodingDatasource.getLocationByAddress(
        street,
        city,
        number,
      );
    } catch (error){
      debugPrint(error.toString());
      return null;
    }
  }
}
