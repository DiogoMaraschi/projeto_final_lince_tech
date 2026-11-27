import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';

import '../../../entities/order/order_summary.dart';
import '../../../modules/order/order_failure.dart';
import '../../../modules/order/usecases/generate_order_pdf_usecase.dart';
import '../../../modules/order/usecases/get_all_order_summaries_usecase.dart';
import '../../../modules/order/usecases/get_order_for_editing_usecase.dart';
import '../../../modules/order/usecases/make_order_delivered_usacase.dart';
import '../../../modules/profile/usecases/get_profile_usecase.dart';

class OrderListController with ChangeNotifier {
  final GetAllOrderSummariesUsecase getAllOrderSummariesUsecase;
  final GenerateOrderPdfUsecase generateOrderPdfUsecase;
  final GetOrderForEditingUsecase getOrderForEditingUsecase;
  final GetProfileUsecase getProfileUsecase;
  final MakeOrderDeliveredUsacase makeOrderDeliveredUsacase;

  OrderListController({
    required this.getAllOrderSummariesUsecase,
    required this.generateOrderPdfUsecase,
    required this.getOrderForEditingUsecase,
    required this.getProfileUsecase,
    required this.makeOrderDeliveredUsacase,
  });

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  OrderSummaryFailure? orderError;
  OrderDeliveryFailure? deliveryError;

  List<OrderSummary> _orderSummary = [];

  List<OrderSummary> get orderSummary => List.unmodifiable(_orderSummary);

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
