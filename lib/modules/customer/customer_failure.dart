/// Lists failures that can happen while saving a customer.
enum CustomerFailure {
  /// The customer could not be saved.
  saveFailed,
  /// Another active customer already uses this CNPJ.
  cnpjAlreadyRegistered,
  /// The customer's map location could not be found.
  locationNotObtained,
  /// The customer could not be found.
  customerNotFound,
}

/// Lists failures that can happen while loading customers.
enum CustomerListFailure {
  /// The customer list could not be loaded.
  customersLoadFailed,
}
