import '../../../entities/address.dart';

/// Creates an [Address] from data returned by an address service.
class AddressModel extends Address {
  /// Creates an address model.
  const AddressModel({
    required super.zipCode,
    required super.street,
    super.neighborhood,
    super.complement,
    required super.city,
    required super.state,
  });

  /// Reads address details from a ViaCEP response.
  factory AddressModel.fromViaCepApiMap(Map<String, dynamic> map) =>
      AddressModel(
        zipCode: map['cep'] as String,
        street: map['logradouro'] as String,
        neighborhood: map['bairro'] as String?,
        complement: map['complemento'] as String?,
        city: map['localidade'] as String,
        state: map['uf'] as String,
      );

  /// Reads address details from a Brasil API response.
  factory AddressModel.fromBrasilApiMap(Map<String, dynamic> map) =>
      AddressModel(
        zipCode: map['cep'] as String,
        street: map['street'] as String,
        neighborhood: map['neighborhood'] as String?,
        complement: '',
        city: map['city'] as String,
        state: map['state'] as String,
      );
}
