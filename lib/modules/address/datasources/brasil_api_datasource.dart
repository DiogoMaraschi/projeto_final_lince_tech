import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/address_model.dart';

/// Loads address data from Brasil API.
class BrasilApiDatasource {
  /// Loads an address using its postal code.
  Future<AddressModel> getByZipcode(String zipcode) async {
    final url = Uri.parse('https://brasilapi.com.br/api/cep/v1/$zipcode');

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Erro ao consultar CEP');
    }

    final data = jsonDecode(response.body);

    return AddressModel.fromBrasilApiMap(data);
  }
}
