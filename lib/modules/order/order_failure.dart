enum OrderFailure {
  profileCoordinatesMissing,
  deliveryNotCalculated,
  invalidOrder,
  saveFailed,
  orderNotFound,
  cannotEditDeliveredOrder
}

enum OrderSummaryFailure { orderSummariesLoadFailed }

enum OrderDeliveryFailure { saveFailed, orderNotFound, alreadyDelivered }
