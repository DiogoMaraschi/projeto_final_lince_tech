import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';

import '../../../../../l10n/app_localizations.dart';
import '../../../../../main.dart';
import '../../../../../modules/order/order_failure.dart';
import '../../../../shared/widgets/error_dialog.dart';
import '../../../details/pages/order_details.dart';
import '../../order_list_controller.dart';
import '../pdf/order_pdf_preview.dart';
import 'order_list_card.dart';

class OrderListPage extends StatelessWidget {
  const OrderListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OrderListController(
        getAllOrderSummariesUsecase: injection.getAllOrderSummariesUsecase,
        getOrderForEditingUsecase: injection.getOrderForEditingUsecase,
        generateOrderPdfUsecase: injection.generateOrderPdfUsecase,
        getProfileUsecase: injection.getProfileUsecase,
        makeOrderDeliveredUsacase: injection.makeOrderDeliveredUsacase,
      )..getAllOrderSummary(),
      child: const _OrderListPage(),
    );
  }
}

class _OrderListPage extends StatelessWidget {
  const _OrderListPage();

  @override
  Widget build(BuildContext context) {
    return Consumer<OrderListController>(
      builder: (context, controller, child) {
        final l10n = AppLocalizations.of(context)!;

        return Scaffold(
          appBar: AppBar(title: Text(l10n.orderListTitle)),
          body: controller.isLoading
              ? Center(child: CircularProgressIndicator())
              : controller.orderError != null
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(l10n.orderSummaryLoadError),
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed: () => controller.getAllOrderSummary(),
                        child: Text(l10n.tryAgain),
                      ),
                    ],
                  ),
                )
              : controller.orderSummary.isEmpty
              ? Center(
                  child: Text(AppLocalizations.of(context)!.orderListEmpty),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 16, 0, 16),
                  itemCount: controller.orderSummary.length,
                  itemBuilder: (context, index) {
                    final orderSummary = controller.orderSummary[index];
                    final isDelivered = orderSummary.deliveredAt != null;

                    Future<void> generatePdf() async {
                      final primaryColorArgb = Theme.of(
                        context,
                      ).colorScheme.primary.toARGB32();

                      final bytes = await controller.generatePdf(
                        orderSummary.id,
                        primaryColorArgb,
                        context,
                      );

                      if (!context.mounted) return;

                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              OrderPdfPreview(pdfBytes: bytes),
                        ),
                      );
                    }

                    Future<void> makeAsDelivered() async {
                      final saved = await controller.makeOrderDelivered(
                        orderSummary.id,
                      );

                      if (!context.mounted) return;

                      if (saved) {
                        await controller.getAllOrderSummary();
                      } else {
                        final message = switch (controller.deliveryError) {
                          null => l10n.orderDeliverySaveFailed,
                          OrderDeliveryFailure.saveFailed =>
                            l10n.orderDeliverySaveFailed,
                          OrderDeliveryFailure.orderNotFound =>
                            l10n.orderDeliveryOrderNotFound,
                          OrderDeliveryFailure.alreadyDelivered =>
                            l10n.orderAlreadyDelivered,
                        };

                        await showErrorDialog(context, message: message);
                      }
                    }

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Slidable(
                        key: ValueKey(orderSummary.id),
                        endActionPane: ActionPane(
                          motion: const DrawerMotion(),
                          extentRatio: 0.72,
                          children: [
                            SlidableAction(
                              onPressed: (_) async {
                                await showErrorDialog(
                                  context,
                                  message: 'Ainda não implementado',
                                );
                              },
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              icon: Icons.chat,
                              label: 'WhatsApp',
                            ),
                            if (!isDelivered)
                              SlidableAction(
                                onPressed: (_) {
                                  makeAsDelivered();
                                },
                                backgroundColor: Colors.lightGreen,
                                foregroundColor: Colors.white,
                                icon: Icons.local_shipping,
                                label: 'Entregue',
                              ),
                            SlidableAction(
                              onPressed: (_) {
                                generatePdf();
                              },
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              icon: Icons.picture_as_pdf,
                              label: 'PDF',
                              borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(12),
                                topRight: Radius.circular(12),
                              ),
                            ),
                          ],
                        ),
                        child: OrderListCard(
                          orderSummary: orderSummary,
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  print('id na lista ${orderSummary.id}');
                                  return OrderDetailsPage(
                                    orderId: orderSummary.id,
                                  );
                                },
                              ),
                            );
                            if (!context.mounted) return;

                            await controller.getAllOrderSummary();
                          },
                        ),
                      ),
                    );
                  },
                ),
          floatingActionButton: FloatingActionButton(
            heroTag: null,
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => OrderDetailsPage()),
              );

              if (!context.mounted) return;

              controller.getAllOrderSummary();
            },
            backgroundColor: const Color(0xFF4F46E5),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            child: const Icon(Icons.add, size: 28),
          ),
        );
      },
    );
  }
}
