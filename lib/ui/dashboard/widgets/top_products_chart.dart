import 'package:flutter/material.dart';

import '../../../entities/dashboard_summary.dart';

class TopProductsChart extends StatelessWidget {
  const TopProductsChart({super.key, required this.products});

  final List<TopSellingProductsSummary> products;

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return const Text('Nenhum produto vendido.');
    }

    final maxQuantity = products
        .map((product) => product.quantitySold)
        .reduce((a, b) => a > b ? a : b);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: products.map((product) {
            final progress = maxQuantity == 0
                ? 0.0
                : product.quantitySold / maxQuantity;
      
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          product.productName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text('${product.quantitySold} un.'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 10,
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.surfaceContainerHighest,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
