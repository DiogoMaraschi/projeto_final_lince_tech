import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// Shows whether a payment is made at once or in installments.
enum PaymentGroup {
  /// The full amount is paid at once.
  inFull,

  /// The amount is paid in installments.
  installment,
}

/// Lists the payment methods supported by the app.
enum PaymentType {
  /// Credit card payment.
  creditCard(PaymentGroup.installment),
  /// Cash payment.
  cash(PaymentGroup.inFull),
  /// Bank transfer payment.
  bankTransfer(PaymentGroup.inFull),
  /// Pix payment.
  pix(PaymentGroup.inFull);

  /// Creates a payment type with its payment group.
  const PaymentType(this.group);

  /// The group this payment method belongs to.
  final PaymentGroup group;

  /// Returns the translated name of this payment method.
  String translate(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return switch (this) {
      creditCard => l10n.paymentTypeCreditCard,
      cash => l10n.paymentTypeCash,
      bankTransfer => l10n.paymentTypeBankTransfer,
      pix => l10n.paymentTypePix,
    };
  }

  /// The value used to store this payment method in the database.
  String get databaseValue {
    return switch (this) {
      PaymentType.creditCard => 'credit_card',
      PaymentType.cash => 'cash',
      PaymentType.bankTransfer => 'bank_transfer',
      PaymentType.pix => 'pix',
    };
  }

  /// Creates a payment type from its saved database value.
  static PaymentType fromDatabaseValue(String value) {
    return switch (value) {
      'credit_card' => PaymentType.creditCard,
      'cash' => PaymentType.cash,
      'bank_transfer' => PaymentType.bankTransfer,
      'pix' => PaymentType.pix,
      _ => throw ArgumentError('Tipo de pagamento inválido: $value'),
    };
  }
}

/// Stores the payment method, installment count, and extra fee.
class PaymentItem {
  /// The selected payment method.
  final PaymentType paymentType;
  /// The number of installments.
  final int installments;
  /// The extra fee added to the payment, if any.
  final double additionalFee;

  /// Creates payment details for an order.
  const PaymentItem({
    required this.paymentType,
    required this.installments,
    this.additionalFee = 0,
  });
}
