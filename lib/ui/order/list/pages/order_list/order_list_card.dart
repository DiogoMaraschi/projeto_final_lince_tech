import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import '../../../../../core/formatters/display_formatters.dart';
import '../../../../../entities/order/order_summary.dart';
import '../../../../../l10n/app_localizations.dart';

class OrderListCard extends StatelessWidget {
  const OrderListCard({
    super.key,
    required this.orderSummary,
    required this.onTap,
  });

  final OrderSummary orderSummary;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final isDelivered = orderSummary.deliveredAt != null;

    final deliveryDate = isDelivered
        ? orderSummary.deliveredAt
        : orderSummary.estimatedDeliveredAt;

    final deliveryDateLabel = isDelivered
        ? l10n.orderDeliveredOn
        : l10n.orderEstimatedOn;

    final formattedDeliveryDate = DisplayFormatters.formatDateToString(
      deliveryDate,
    );

    final productsCountText = orderSummary.productsCount == 1
        ? l10n.orderProductsCountSingular(orderSummary.productsCount.toString())
        : l10n.orderProductsCountPlural(orderSummary.productsCount.toString());

    final orderInfo = [
      productsCountText,
      if (formattedDeliveryDate.isNotEmpty)
        '$deliveryDateLabel $formattedDeliveryDate',
    ].join(' - ');

    return InkWell(
      onTap: onTap,
      child: Card(
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(0),
            bottomRight: Radius.circular(0),
            bottomLeft: Radius.circular(14),
            topLeft: Radius.circular(14),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 0, 14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.orderNumber(orderSummary.id.toString()),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      orderSummary.customerName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 7),
                    Text(orderInfo, style: const TextStyle(fontSize: 12)),
                    const SizedBox(height: 4),
                    Text(
                      '${orderSummary.paymentItem.paymentType.translate(context)}'
                      '${orderSummary.paymentItem.installments > 1 ? ' · ${orderSummary.paymentItem.installments}x' : ''}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: isDelivered
                                ? Colors.green.shade100
                                : Colors.amber.shade100,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  isDelivered
                                      ? Icons.check_circle_outline
                                      : Icons.schedule_outlined,
                                  size: 16,
                                  color: isDelivered
                                      ? Colors.green.shade800
                                      : Colors.amber.shade900,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  isDelivered
                                      ? l10n.orderDelivered
                                      : l10n.orderPending,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: isDelivered
                                        ? Colors.green.shade800
                                        : Colors.amber.shade900,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          DisplayFormatters.formatMoney(orderSummary.total),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  Slidable.of(context)?.openEndActionPane();
                },
                icon: Icon(Icons.more_vert, color: colors.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
