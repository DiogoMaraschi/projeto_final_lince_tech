import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../../entities/order/order_edit_data.dart';
import '../../../entities/profile.dart';
import '../services/order_pdf_generator.dart';

/// Creates a PDF receipt for an order.
class GenerateOrderPdfUsecase {
  /// The service that builds the PDF file.
  final OrderPdfGenerator _generator;

  /// Creates this use case with the PDF builder.
  GenerateOrderPdfUsecase({required this._generator});

  /// Returns the order receipt as PDF bytes.
  Future<Uint8List> call(
    BuildContext context,
    OrderEditData order,
    Profile profile,
    int primaryColorArgb,
  ) {
    return _generator.generate(context, order, profile, primaryColorArgb);
  }
}
