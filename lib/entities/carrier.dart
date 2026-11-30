/// Stores the details and delivery prices of a carrier.
class Carrier {
  /// The carrier's database ID, when saved.
  final int? id;
  /// The name shown in the app.
  final String name;
  /// The carrier's registered business name.
  final String legalName;
  /// The carrier's CNPJ.
  final String cnpj;
  /// The carrier's email, if provided.
  final String? email;
  /// The carrier's phone number, if provided.
  final String? phoneNumber;
  /// The price charged for each kilometer.
  final double costPerKm;
  /// The lowest delivery price charged by this carrier.
  final double minimumPrice;

  /// Creates a carrier with the given details.
  Carrier({
    this.id,
    required this.name,
    required this.legalName,
    required this.cnpj,
    this.email,
    this.phoneNumber,
    required this.costPerKm,
    required this.minimumPrice,
  });

  /// Returns a carrier with the supplied values changed.
  Carrier copyWith({
    int? id,
    String? name,
    String? legalName,
    String? cnpj,
    String? email,
    String? phoneNumber,
    double? costPerKm,
    double? minimumPrice,
  }) {
    return Carrier(
      id: id ?? this.id,
      name: name ?? this.name,
      legalName: legalName ?? this.legalName,
      cnpj: cnpj ?? this.cnpj,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      costPerKm: costPerKm ?? this.costPerKm,
      minimumPrice: minimumPrice ?? this.minimumPrice,
    );
  }
}
