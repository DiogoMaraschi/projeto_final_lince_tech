import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../../entities/order/order_summary.dart';
import '../../../modules/order/order_failure.dart';
import '../../../modules/order/usecases/generate_order_pdf_usecase.dart';
import '../../../modules/order/usecases/get_all_order_summaries_usecase.dart';
import '../../../modules/order/usecases/get_order_for_editing_usecase.dart';
import '../../../modules/order/usecases/make_order_delivered_usacase.dart';
import '../../../modules/profile/usecases/get_profile_usecase.dart';

/// Manages the order list, PDF generation, and delivery actions.
class OrderListController with ChangeNotifier {
  /// Loads the summaries shown in the order list.
  final GetAllOrderSummariesUsecase getAllOrderSummariesUsecase;
  /// Builds PDF receipts for orders.
  final GenerateOrderPdfUsecase generateOrderPdfUsecase;
  /// Loads full order data before generating a receipt.
  final GetOrderForEditingUsecase getOrderForEditingUsecase;
  /// Loads the shop profile for order receipts.
  final GetProfileUsecase getProfileUsecase;
  /// Saves the delivery date for an order.
  final MakeOrderDeliveredUsacase makeOrderDeliveredUsacase;

  /// Creates a controller with the operations used by the order list.
  OrderListController({
    required this.getAllOrderSummariesUsecase,
    required this.generateOrderPdfUsecase,
    required this.getOrderForEditingUsecase,
    required this.getProfileUsecase,
    required this.makeOrderDeliveredUsacase,
  });

  bool _isLoading = false;

  /// Whether the order list is currently loading.
  bool get isLoading => _isLoading;

  /// The latest failure while loading orders.
  OrderSummaryFailure? orderError;
  /// The latest failure while marking an order as delivered.
  OrderDeliveryFailure? deliveryError;

  List<OrderSummary> _orderSummary = [];

  /// The order summaries currently shown in the list.
  List<OrderSummary> get orderSummary => List.unmodifiable(_orderSummary);

  /// Loads all order summaries.
  Future<void> getAllOrderSummary() async {
    _isLoading = true;
    orderError = null;
    notifyListeners();

    try {
      final result = await getAllOrderSummariesUsecase();

      result.fold(
        (failure) {
          orderError = failure;
        },
        (list) {
          _orderSummary = list;
          orderError = null;
        },
      );
    } on Exception catch (e) {
      debugPrint('Erro $e');
      orderError = OrderSummaryFailure.orderSummariesLoadFailed;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Generates a PDF receipt for the selected order.
  Future<Uint8List> generatePdf(
    int orderId,
    int primaryColorArgb,
    BuildContext context,
  ) async {
    final order = await getOrderForEditingUsecase(orderId);

    if (order == null) {
      throw StateError('Pedido não encontrado.');
    }

    final profileResult = await getProfileUsecase();

    final profile = profileResult.fold(
      (failure) =>
          throw StateError('Não foi possível carregar o perfil: $failure'),
      (profile) => profile,
    );

    return generateOrderPdfUsecase(context, order, profile, primaryColorArgb);
  }

  /// Marks an order as delivered and reports whether it succeeded.
  Future<bool> makeOrderDelivered(int id) async {
    deliveryError = null;
    notifyListeners();

    try {
      final result = await makeOrderDeliveredUsacase(id);

      return result.fold<bool>(
        (failure) {
          deliveryError = failure;
          notifyListeners();
          return false;
        },
        (_) {
          return true;
        },
      );
    } on Exception catch (e) {
      debugPrint('Erro $e');
      deliveryError = OrderDeliveryFailure.saveFailed;
      return false;
    }
  }
}
