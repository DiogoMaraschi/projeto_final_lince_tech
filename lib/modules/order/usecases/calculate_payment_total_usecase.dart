import '../../../entities/order/payment_type.dart';

/// Calculates the order total, including the card fee when needed.
class CalculatePaymentTotalUsecase {

  /// Returns the total price for the selected payment method.
  double call(PaymentItem paymentItem, double orderTotal) {
    if (paymentItem.paymentType == PaymentType.creditCard &&
        paymentItem.installments > 1)
      return (orderTotal * 1.04);

    return orderTotal;
  }
}
