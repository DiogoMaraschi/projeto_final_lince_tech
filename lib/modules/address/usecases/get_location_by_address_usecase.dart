import 'package:geocoding/geocoding.dart';

import '../repository.dart';

/// Finds map coordinates for an address.
class GetLocationByAddressUsecase {
  /// The address service used by this use case.
  final AddressRepository repository;

  /// Creates this use case with its address service.
  GetLocationByAddressUsecase({required this.repository});

  /// Returns the map location for the given street, city, and number.
  Future<Location?> call(String street, String city, String number)async{
   return await repository.getLocationByAddress(street, city, number);
}
}
