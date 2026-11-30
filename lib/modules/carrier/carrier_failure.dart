/// Lists failures that can happen while saving a carrier.
enum CarrierFailure {
  /// The carrier could not be saved.
  saveFailed,
  /// Another active carrier already uses this CNPJ.
  cnpjAlreadyRegistered,
  /// The carrier could not be found.
  carrierNotFound,
}

/// Lists failures that can happen while loading carriers.
enum CarrierListFailure {
  /// The carrier list could not be loaded.
  carriersLoadFailed,
}
