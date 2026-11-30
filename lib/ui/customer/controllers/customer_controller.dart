import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../core/utils/digits_only.dart';
import '../../../entities/customer/costumer.dart';
import '../../../entities/customer/establishment_type.dart';
import '../../../modules/address/usecases/get_address_by_zipcode.dart';
import '../../../modules/address/usecases/get_location_by_address_usecase.dart';
import '../../../modules/cnpj/usecases/get_cnpj_usecase.dart';
import '../../../modules/customer/customer_failure.dart';
import '../../../modules/customer/usecases/create_customer_usecase.dart';
import '../../../modules/customer/usecases/delete_customer_usecase.dart';
import '../../../modules/customer/usecases/update_customer_usecase.dart';

/// Manages the customer form, address lookup, and map location.
class CustomerController with ChangeNotifier {
  final Customer? _customerReceived;
  final GetAddressByZipcodeUsecase _getAddressByZipcodeUsecase;
  final GetCnpjUsecase _getCnpjUsecase;
  final CreateCustomerUsecase _createCustomerUsecase;
  final UpdateCustomerUsecase _updateCustomerUsecase;
  final DeleteCustomerUsecase _deleteCustomerUsecase;
  final GetLocationByAddressUsecase _getLocationByAddressUsecase;

  /// Creates a controller with the operations used by the customer form.
  CustomerController({
    required this._getAddressByZipcodeUsecase,
    required this._getCnpjUsecase,
    required this._createCustomerUsecase,
    required this._updateCustomerUsecase,
    required this._deleteCustomerUsecase,
    required this._getLocationByAddressUsecase,
    Customer? customer,
  }) : _customerReceived = customer {
    if (customer != null) {
      _fillFields(customer);
    }

    streetController.addListener(_onAddressChanged);
    cityController.addListener(_onAddressChanged);
    numberController.addListener(_onAddressChanged);
  }

  /// Controls the customer name field.
  final nameController = TextEditingController();
  /// Controls the legal name field.
  final legalNameController = TextEditingController();
  /// Controls the CNPJ field.
  final cnpjController = TextEditingController();
  /// Controls the email field.
  final emailController = TextEditingController();
  /// Controls the phone field.
  final phoneController = TextEditingController();

  /// Controls the postal code field.
  final zipcodeController = TextEditingController();
  /// Controls the city field.
  final cityController = TextEditingController();
  /// Controls the state field.
  final stateController = TextEditingController();
  /// Controls the street field.
  final streetController = TextEditingController();
  /// Controls the street number field.
  final numberController = TextEditingController();
  /// Controls the neighborhood field.
  final neighborhoodController = TextEditingController();
  /// Controls the extra address details field.
  final complementController = TextEditingController();

  bool _isLoading = false;
  EstablishmentType? _establishmentType;
  LatLng? _location;
  Timer? _addressDebounce;
  String? _lastSearchedAddress;

  /// The latest failure while saving the customer.
  CustomerFailure? error;

  /// The customer's location on the map.
  LatLng? get location => _location;

  /// The selected customer business type.
  EstablishmentType? get establishmentType => _establishmentType;

  /// Changes the selected customer business type.
  void setEstablishmentType(EstablishmentType? value) {
    _establishmentType = value;
  }

  /// Whether a lookup is currently running.
  bool get isLoading => _isLoading;

  /// Whether this form is editing an existing customer.
  bool get isEditing => _customerReceived != null;

  @override
  void dispose() {
    _addressDebounce?.cancel();

    streetController.removeListener(_onAddressChanged);
    cityController.removeListener(_onAddressChanged);
    numberController.removeListener(_onAddressChanged);

    cnpjController.dispose();
    nameController.dispose();
    legalNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  /// Fills address fields using the postal code lookup.
  Future<void> searchZipcode() async {
    _isLoading = true;
    notifyListeners();

    try {
      final result = await _getAddressByZipcodeUsecase(zipcodeController.text);

      stateController.text = result.state;
      cityController.text = result.city;
      streetController.text = result.street;
      neighborhoodController.text = result.neighborhood ?? '';

      notifyListeners();
    } catch (e) {
      print(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Fills company fields using the CNPJ lookup.
  Future<void> searchCnpj() async {
    _isLoading = true;
    notifyListeners();

    try {
      final result = await _getCnpjUsecase(cnpjController.text);

      nameController.text = result.nomeFantasia;
      legalNameController.text = result.razaoSocial;
      emailController.text = result.email ?? '';
      phoneController.text = result.telefone ?? '';

      _isLoading = false;

      notifyListeners();
    } catch (e) {
      print(e);
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Creates or updates the customer and reports whether it succeeded.
  Future<bool> saveCustomer() async {
    final location = _location;
    if (location == null) {
      error = CustomerFailure.locationNotObtained;
      notifyListeners();
      return false;
    }

    final customerEdited = Customer(
      id: _customerReceived?.id,
      name: nameController.text,
      cnpj: digitsOnly(cnpjController.text),
      legalName: legalNameController.text,
      establishmentType: _establishmentType!,
      state: stateController.text,
      city: cityController.text,
      zipCode: digitsOnly(zipcodeController.text),
      street: streetController.text,
      number: numberController.text,
      phoneNumber: digitsOnly(phoneController.text),
      email: emailController.text,
      latitude: location.latitude,
      longitude: location.longitude,
    );

    try {
      final result = isEditing
          ? await _updateCustomerUsecase(customerEdited)
          : await _createCustomerUsecase(customerEdited);

      return result.fold<bool>(
        (failure) {
          error = failure;
          return false;
        },
        (_) {
          error = null;
          return true;
        },
      );
    } on Exception catch (e) {
      debugPrint('Erro $e');

      error = CustomerFailure.saveFailed;

      return false;
    } finally {
      notifyListeners();
    }
  }

  void _fillFields(Customer customer) {
    nameController.text = customer.name;
    cnpjController.text = customer.cnpj;
    legalNameController.text = customer.legalName;
    emailController.text = customer.email ?? '';
    phoneController.text = customer.phoneNumber ?? '';

    stateController.text = customer.state;
    cityController.text = customer.city;
    zipcodeController.text = customer.zipCode;
    streetController.text = customer.street;
    numberController.text = customer.number;

    setEstablishmentType(customer.establishmentType);

    _location = LatLng(customer.latitude, customer.longitude);
  }

  /// Removes the current customer and reports whether it succeeded.
  Future<bool> delete() async {
    final id = _customerReceived?.id;
    if (id == null) return false;

    try {
      await _deleteCustomerUsecase(id);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Updates the map location using the current address fields.
  Future<void> getLocationByAddress() async {
    final street = streetController.text;
    final city = cityController.text;
    final number = numberController.text;

    if (street.isEmpty || city.isEmpty || number.isEmpty) return;

    try {
      final result = await _getLocationByAddressUsecase(street, city, number);

      if (result == null) return;

      _location = LatLng(result.latitude, result.longitude);
      notifyListeners();
    } catch (e) {
      debugPrint('Não foi possível localizar o endereço $e');
    }
  }

  void _onAddressChanged() {
    _addressDebounce?.cancel();
    _location = null;

    final street = streetController.text.trim();
    final city = cityController.text.trim();
    final number = numberController.text.trim();

    if (street.isEmpty || city.isEmpty || number.isEmpty) {
      _lastSearchedAddress = null;
      return;
    }

    final address = '$street|$number|$city';
    _addressDebounce = Timer(const Duration(milliseconds: 700), () {
      if (address == _lastSearchedAddress) return;

      _lastSearchedAddress = address;
      getLocationByAddress();
    });
  }
}
