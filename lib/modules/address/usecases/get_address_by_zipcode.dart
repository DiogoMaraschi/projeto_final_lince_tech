import '../../../core/utils/digits_only.dart';
import '../../../entities/address.dart';
import '../repository.dart';

/// Finds an address using its postal code.
class GetAddressByZipcodeUsecase {
  /// The address service used by this use case.
  final AddressRepository repository;

  /// Creates this use case with its address service.
  GetAddressByZipcodeUsecase({required this.repository});

  /// Removes formatting from the postal code and looks up the address.
  Future<Address> call(String zipcode) {
    final onlyDigitsZipcode = digitsOnly(zipcode);
    return repository.getByZipcode(onlyDigitsZipcode);
  }
}
