/// Stores the shop details used in the app and order receipts.
class Profile {
  /// The profile's database ID, when saved.
  final int? id;
  /// The shop name shown in the app.
  final String name;
  /// The shop's registered name, if provided.
  final String? legalName;
  /// The shop's CNPJ.
  final String cnpj;
  /// The state where the shop is located.
  final String state;
  /// The city where the shop is located.
  final String city;
  /// The shop's postal code.
  final String zipCode;
  /// The shop's street address.
  final String street;
  /// The number in the shop's street address.
  final String number;
  /// The neighborhood, if provided.
  final String? neighborhood;
  /// Extra address details, if provided.
  final String? complement;
  /// The shop's map latitude.
  final double latitude;
  /// The shop's map longitude.
  final double longitude;
  /// The local path to the shop logo, if provided.
  final String? imagePath;

  /// Creates a shop profile with the given details.
  Profile({
    this.id,
    required this.name,
    this.legalName,
    required this.cnpj,
    required this.state,
    required this.city,
    required this.zipCode,
    required this.street,
    required this.number,
    this.neighborhood,
    this.complement,
    required this.latitude,
    required this.longitude,
    this.imagePath,
  });
}
