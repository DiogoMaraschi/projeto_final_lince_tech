import 'package:flutter/material.dart';

import '../../../../core/utils/digits_only.dart';
import '../../../../entities/carrier.dart';
import '../../../../modules/carrier/carrier_failure.dart';
import '../../../../modules/carrier/usecases/create_carrier_usecase.dart';
import '../../../../modules/carrier/usecases/delete_carrier_usecase.dart';
import '../../../../modules/carrier/usecases/update_carrier_usecase.dart';
import '../../../../modules/cnpj/usecases/get_cnpj_usecase.dart';

class CarrierController with ChangeNotifier {
  final Carrier? _carrierReceived;
  final GetCnpjUsecase _getCnpjUsecase;
  final CreateCarrierUsecase _createCarrierUsecase;
  final UpdateCarrierUsecase _updateCarrierUsecase;
  final DeleteCarrierUsecase _deleteCarrierUsecase;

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

  final nameController = TextEditingController();
  final legalNameController = TextEditingController();
  final cnpjController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final costPerKmController = TextEditingController();
  final minimumPriceController = TextEditingController();

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  bool get isEditing => _carrierReceived != null;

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
