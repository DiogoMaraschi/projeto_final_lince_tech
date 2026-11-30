import 'establishment_type.dart';

/// Stores the details of a customer.
class Customer {
  /// The customer's database ID, when saved.
  final int? id;
  /// The name shown in the app.
  final String name;
  /// The customer's CNPJ.
  final String cnpj;
  /// The customer's registered business name.
  final String legalName;
  /// The customer's phone number, if provided.
  final String? phoneNumber;
  /// The customer's email, if provided.
  final String? email;
  /// The kind of business the customer runs.
  final EstablishmentType establishmentType;
  /// The state where the customer is located.
  final String state;
  /// The city where the customer is located.
  final String city;
  /// The customer's postal code.
  final String zipCode;
  /// The customer's street address.
  final String street;
  /// The number in the customer's street address.
  final String number;
  /// The customer's map latitude.
  final double latitude;
  /// The customer's map longitude.
  final double longitude;

  /// Creates a customer with the given details.
  Customer({
    this.id,
    required this.name,
    required this.cnpj,
    required this.legalName,
    this.phoneNumber,
    this.email,
    required this.establishmentType,
    required this.state,
    required this.city,
    required this.zipCode,
    required this.street,
    required this.number,
    required this.latitude,
    required this.longitude,
  });

  /// Returns a customer with the supplied values changed.
  Customer copyWith({
    int? id,
    String? name,
    String? cnpj,
    String? legalName,
    String? phoneNumber,
    String? email,
    EstablishmentType? establishmentType,
    String? state,
    String? city,
    String? zipCode,
    String? street,
    String? number,
    double? latitude,
    double? longitude,
  }) {
    return Customer(
      id: id ?? this.id,
      name: name ?? this.name,
      cnpj: cnpj ?? this.cnpj,
      legalName: legalName ?? this.legalName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      establishmentType: establishmentType ?? this.establishmentType,
      state: state ?? this.state,
      city: city ?? this.city,
      zipCode: zipCode ?? this.zipCode,
      street: street ?? this.street,
      number: number ?? this.number,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}

