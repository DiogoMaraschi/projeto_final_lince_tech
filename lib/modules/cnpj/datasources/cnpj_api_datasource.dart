import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/cnpj_model.dart';

/// Loads company details from Brasil API.
class CnpjApiDatasource {
  /// Loads company details using a CNPJ.
  Future<CnpjModel> getCnpj(String cnpj) async {
    final url = Uri.parse('https://brasilapi.com.br/api/cnpj/v1/$cnpj');

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Erro ao consultar CNPJ');
    }

    final data = jsonDecode(response.body);

    return CnpjModel.fromMap(data);
  }
}
