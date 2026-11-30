/// Stores company details returned by a CNPJ lookup.
class CnpjModel {
  /// The company's CNPJ.
  final String cnpj;
  /// The company's registered name.
  final String razaoSocial;
  /// The company's public name.
  final String nomeFantasia;
  /// The company's email, if available.
  final String? email;
  /// The company's phone number, if available.
  final String? telefone;

  /// The postal code, if available.
  final String? cep;
  /// The state abbreviation, if available.
  final String? estado;
  /// The city, if available.
  final String? cidade;
  /// The street name, if available.
  final String? rua;
  /// The street number, if available.
  final String? numero;
  /// The neighborhood, if available.
  final String? bairro;
  /// Extra address details, if available.
  final String? complemento;

  /// Creates company details from the available information.
  CnpjModel({
    required this.cnpj,
    required this.razaoSocial,
    required this.nomeFantasia,
    this.email,
    this.telefone,
    this.cep,
    this.estado,
    this.cidade,
    this.rua,
    this.numero,
    this.bairro,
    this.complemento,
  });

  /// Reads company details from an API response.
  factory CnpjModel.fromMap(Map<String, dynamic> map) {
    return CnpjModel(
      cnpj: map['cnpj'] as String,
      razaoSocial: map['razao_social'] as String,
      nomeFantasia: map['nome_fantasia'] as String,
      email: map['email'] as String?,
      telefone: map['ddd_telefone_1'] as String?,
      cep: map['cep'] as String?,
      estado: map['uf'] as String?,
      cidade: map['municipio'] as String?,
      rua: map['logradouro'] as String?,
      numero: map['numero'] as String?,
      bairro: map['bairro'] as String?,
      complemento: map['complemento'] as String?,
    );
  }
}
