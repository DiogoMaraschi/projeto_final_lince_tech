/// Lists failures that can happen while saving an order.
enum OrderFailure {
  /// The shop profile needs valid map coordinates.
  profileCoordinatesMissing,
  /// The delivery price was not calculated.
  deliveryNotCalculated,
  /// The order has missing or invalid data.
  invalidOrder,
  /// The order could not be saved.
  saveFailed,
  /// The order could not be found.
  orderNotFound,
  /// A delivered order cannot be edited.
  cannotEditDeliveredOrder
}

/// Lists failures that can happen while loading order summaries.
enum OrderSummaryFailure {
  /// The order list could not be loaded.
  orderSummariesLoadFailed,
}

/// Lists failures that can happen while marking an order as delivered.
enum OrderDeliveryFailure {
  /// The delivery date could not be saved.
  saveFailed,
  /// The order could not be found.
  orderNotFound,
  /// The order was already delivered.
  alreadyDelivered,
}
