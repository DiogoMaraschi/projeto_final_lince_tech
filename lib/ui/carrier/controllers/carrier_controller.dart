import 'package:flutter/material.dart';

import '../../../../core/utils/digits_only.dart';
import '../../../../entities/carrier.dart';
import '../../../../modules/carrier/carrier_failure.dart';
import '../../../../modules/carrier/usecases/create_carrier_usecase.dart';
import '../../../../modules/carrier/usecases/delete_carrier_usecase.dart';
import '../../../../modules/carrier/usecases/update_carrier_usecase.dart';
import '../../../../modules/cnpj/usecases/get_cnpj_usecase.dart';

/// Manages the carrier form and its saved data.
class CarrierController with ChangeNotifier {
  final Carrier? _carrierReceived;
  final GetCnpjUsecase _getCnpjUsecase;
  final CreateCarrierUsecase _createCarrierUsecase;
  final UpdateCarrierUsecase _updateCarrierUsecase;
  final DeleteCarrierUsecase _deleteCarrierUsecase;

  /// Creates a controller with the operations used by the carrier form.
  CarrierController({
    required this._getCnpjUsecase,
    required this._createCarrierUsecase,
    required this._updateCarrierUsecase,
    required this._deleteCarrierUsecase,
    Carrier? carrier,
  }) : _carrierReceived = carrier {
    if (carrier != null) {
      _fillFields(carrier);
    }
  }

  /// Controls the carrier name field.
  final nameController = TextEditingController();
  /// Controls the legal name field.
  final legalNameController = TextEditingController();
  /// Controls the CNPJ field.
  final cnpjController = TextEditingController();
  /// Controls the email field.
  final emailController = TextEditingController();
  /// Controls the phone field.
  final phoneController = TextEditingController();
  /// Controls the cost per kilometer field.
  final costPerKmController = TextEditingController();
  /// Controls the minimum delivery price field.
  final minimumPriceController = TextEditingController();

  bool _isLoading = false;

  /// Whether a lookup is currently running.
  bool get isLoading => _isLoading;

  /// Whether this form is editing an existing carrier.
  bool get isEditing => _carrierReceived != null;

  /// The latest failure while saving the carrier.
  CarrierFailure? error;

  @override
  void dispose() {
    cnpjController.dispose();
    nameController.dispose();
    legalNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    costPerKmController.dispose();
    minimumPriceController.dispose();

    super.dispose();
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

  /// Creates or updates the carrier and reports whether it succeeded.
  Future<bool> saveCarrier() async {
    final carrierEdited = Carrier(
      id: _carrierReceived?.id,
      name: nameController.text,
      costPerKm: _parseMoney(costPerKmController.text),
      minimumPrice: _parseMoney(minimumPriceController.text),
      legalName: legalNameController.text,
      email: emailController.text,
      cnpj: digitsOnly(cnpjController.text),
      phoneNumber: digitsOnly(phoneController.text),
    );

    try {
      final result = isEditing
          ? await _updateCarrierUsecase(carrierEdited)
          : await _createCarrierUsecase(carrierEdited);

      return result.fold((failure){
        error = failure;
        return false;
      }, (_){
        error = null;
        return true;
      });
    } on Exception catch (e) {
      debugPrint('Erro $e');
      error = CarrierFailure.saveFailed;
      return false;
    }
    finally {
      notifyListeners();
    }
  }

  double _parseMoney(String value) {
    final digits = digitsOnly(value);
    return int.parse(digits) / 100;
  }

  void _fillFields(Carrier carrier) {
    nameController.text = carrier.name;
    legalNameController.text = carrier.legalName;
    cnpjController.text = carrier.cnpj;
    emailController.text = carrier.email ?? '';
    phoneController.text = carrier.phoneNumber ?? '';
    costPerKmController.text = carrier.costPerKm.toString();
    minimumPriceController.text = carrier.minimumPrice.toString();
  }

  /// Removes the current carrier and reports whether it succeeded.
  Future<bool> delete() async {
    if (_carrierReceived?.id == null) {
      return false;
    }

    try {
      await _deleteCarrierUsecase(_carrierReceived!.id!);
      return true;
    } catch (e) {
      return false;
    }
  }
}
