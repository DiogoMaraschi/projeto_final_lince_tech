/// Lists failures that can happen while saving a product.
enum ProductFailure {
  /// The product could not be saved.
  saveFailed,
  /// Another active product already uses this barcode.
  barcodeAlreadyRegistered,
  /// The product could not be found.
  productNotFound,
}

/// Lists failures that can happen while loading products.
enum ProductListFailure {
  /// The product list could not be loaded.
  productsLoadFailed,
}
