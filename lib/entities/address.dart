/// Stores address details returned by a postal code search.
class Address {
  /// The postal code.
  final String zipCode;
  /// The street name.
  final String street;
  /// The neighborhood, if available.
  final String? neighborhood;
  /// Extra address details, if available.
  final String? complement;
  /// The city.
  final String city;
  /// The state abbreviation.
  final String state;

  /// Creates an address from the available details.
  const Address({
    required this.zipCode,
    required this.street,
    this.neighborhood,
    this.complement,
    required this.city,
    required this.state,
  });
}
