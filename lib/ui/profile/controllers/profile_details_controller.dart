import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../core/utils/digits_only.dart';
import '../../../entities/profile.dart';
import '../../../modules/address/usecases/get_address_by_zipcode.dart';
import '../../../modules/address/usecases/get_location_by_address_usecase.dart';
import '../../../modules/cnpj/usecases/get_cnpj_usecase.dart';
import '../../../modules/imagePicker/usecases/capture_image_usecase.dart';
import '../../../modules/imagePicker/usecases/pick_image_from_galery_usecase.dart';
import '../../../modules/profile/profile_failure.dart';
import '../../../modules/profile/usecases/create_profile_usecase.dart';
import '../../../modules/profile/usecases/get_profile_usecase.dart';
import '../../../modules/profile/usecases/update_profile_usecase.dart';
import '../../formatters/input_formatters.dart';

/// Manages the shop profile form, image selection, and map location.
class ProfileDetailsController with ChangeNotifier {
  Profile? _profileReceived;
  final GetAddressByZipcodeUsecase _getAddressByZipcodeUsecase;
  final GetLocationByAddressUsecase _getLocationByAddressUsecase;
  final GetCnpjUsecase _getCnpjUsecase;
  final PickImageFromGaleryUsecase _pickImageFromGaleryUsecase;
  final CaptureImageUsecase _captureImageUsecase;
  final CreateProfileUsecase _createProfileUsecase;
  final UpdateProfileUsecase _updateProfileUsecase;
  final GetProfileUsecase _getProfileUsecase;

  /// Creates a controller with the operations used by the profile form.
  ProfileDetailsController({
    required this._getCnpjUsecase,
    required this._getAddressByZipcodeUsecase,
    required this._getLocationByAddressUsecase,
    required this._pickImageFromGaleryUsecase,
    required this._captureImageUsecase,
    required this._createProfileUsecase,
    required this._updateProfileUsecase,
    required this._getProfileUsecase,
    Profile? profile,
  }) : _profileReceived = profile {
    if (profile != null) _fillFields(profile);

    streetController.addListener(_onAddressChanged);
    cityController.addListener(_onAddressChanged);
    numberController.addListener(_onAddressChanged);
  }

  /// Controls the shop name field.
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

  GoogleMapController? _mapController;

  String? _imagePath;
  bool _isLoading = false;
  LatLng? _location;
  /// The map position shown before an address is selected.
  LatLng defaultPosition = LatLng(-23.5505, -46.6333);
  Timer? _addressDebounce;
  String? _lastSearchedAddress;

  /// The latest failure while working with the profile.
  ProfileFailure? error;

  /// Whether this form is editing an existing profile.
  bool get isEditing => _profileReceived != null;

  /// Whether a lookup or profile load is currently running.
  bool get isLoading => _isLoading;

  /// The local path of the selected shop image.
  String? get imagePath => _imagePath;

  /// The shop location shown on the map.
  LatLng? get location => _location;

  /// Stores the Google Maps controller.
  void setController(GoogleMapController controller) {
    _mapController = controller;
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
      debugPrint(e.toString());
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

      _isLoading = false;

      notifyListeners();
    } catch (e) {
      debugPrint(e.toString());
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Takes a photo and selects it for the shop profile.
  Future<void> captureImage() async {
    final path = await _captureImageUsecase();

    if (path != null) {
      _imagePath = path;
      notifyListeners();
    }
  }

  /// Selects an image from the gallery for the shop profile.
  Future<void> pickImageFromGalery() async {
    final path = await _pickImageFromGaleryUsecase();

    if (path != null) {
      _imagePath = path;
      notifyListeners();
    }
  }

  /// Removes the currently selected shop image.
  void deleteSelectedImage() {
    _imagePath = null;
    notifyListeners();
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
      changeCameraPosition();
      notifyListeners();
    } catch (e) {
      debugPrint('Não foi possível localizar o endereço $e');
    }
  }

  /// Moves the map camera to the selected location.
  void changeCameraPosition() {
    _mapController!.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: LatLng(_location!.latitude, _location!.longitude),
          zoom: 18,
        ),
      ),
    );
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

  /// Creates or updates the profile and reports whether it succeeded.
  Future<bool> saveProfile() async {
    final location = _location;
    if (location == null) {
      error = ProfileFailure.profileCoordinatesMissing;
      notifyListeners();
      return false;
    }

    try {
      final profileEdited = Profile(
        id: _profileReceived?.id,
        name: nameController.text,
        legalName: legalNameController.text,
        cnpj: digitsOnly(cnpjController.text),
        state: stateController.text,
        city: cityController.text,
        zipCode: digitsOnly(zipcodeController.text),
        street: streetController.text,
        number: numberController.text,
        neighborhood: neighborhoodController.text,
        complement: complementController.text,
        latitude: location.latitude,
        longitude: location.longitude,
        imagePath: _imagePath,
      );

      final result = isEditing
          ? await _updateProfileUsecase(profileEdited)
          : await _createProfileUsecase(profileEdited);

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
      error = ProfileFailure.saveFailed;
      return false;
    } finally {
      notifyListeners();
    }
  }

  /// Loads the saved profile into the form fields.
  Future<void> getProfile() async {
    error = null;
    _isLoading = true;
    notifyListeners();

    try {
      final result = await _getProfileUsecase();

      result.fold(
        (failure) {
          error = failure;
        },
        (data) {
          _profileReceived = data;
        },
      );

      if (_profileReceived != null) {
        _fillFields(_profileReceived!);
        _location = LatLng(
          _profileReceived!.latitude,
          _profileReceived!.longitude,
        );
      }
    } on Exception catch (e) {
      debugPrint('ERRO $e');
      error = ProfileFailure.loadFailed;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void _fillFields(Profile profile) {
    nameController.text = profile.name;
    legalNameController.text = profile.legalName ?? '';
    cnpjController.text = InputFormatters.cnpj().maskText(profile.cnpj);
    _imagePath = profile.imagePath;
    zipcodeController.text = InputFormatters.zipcode().maskText(
      profile.zipCode,
    );
    stateController.text = profile.state;
    cityController.text = profile.city;
    streetController.text = profile.street;
    numberController.text = profile.number;
    neighborhoodController.text = profile.neighborhood ?? '';
    complementController.text = profile.complement ?? '';
  }

  @override
  void dispose() {
    _addressDebounce?.cancel();

    streetController.removeListener(_onAddressChanged);
    cityController.removeListener(_onAddressChanged);
    numberController.removeListener(_onAddressChanged);

    nameController.dispose();
    legalNameController.dispose();
    cnpjController.dispose();
    emailController.dispose();
    phoneController.dispose();

    zipcodeController.dispose();
    cityController.dispose();
    stateController.dispose();
    streetController.dispose();
    numberController.dispose();
    neighborhoodController.dispose();
    complementController.dispose();

    super.dispose();
  }
}
