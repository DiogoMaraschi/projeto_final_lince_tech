enum OrderFailure {
  profileCoordinatesMissing,
  deliveryNotCalculated,
  invalidOrder,
  saveFailed,
  orderNotFound,
}

enum OrderSummaryFailure { orderSummariesLoadFailed }

enum OrderDeliveryFailure { saveFailed, orderNotFound, alreadyDelivered }
