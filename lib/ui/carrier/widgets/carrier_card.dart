import 'package:flutter/material.dart';

import '../../../core/formatters/display_formatters.dart';
import '../../../entities/carrier.dart';
import '../../../l10n/app_localizations.dart';
import '../../app_theme.dart';

class CarrierCard extends StatelessWidget {
  const CarrierCard({super.key, required this.carrier, required this._onTap});

  final Carrier carrier;
  final VoidCallback _onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    carrier.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 20, fontWeight: .w500),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'CNPJ: ${DisplayFormatters.formatCnpj(carrier.cnpj)}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _CarrierPrice(
                          label: l10n.carrierCostPerKm,
                          value: DisplayFormatters.formatMoney(
                            carrier.costPerKm,
                          ),
                          valueColor: AppTheme.primaryColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _CarrierPrice(
                          label: l10n.carrierMinimumPrice,
                          value: DisplayFormatters.formatMoney(
                            carrier.minimumPrice,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 4),
            IconButton(
              onPressed: _onTap,
              icon: const Icon(
                Icons.chevron_right,
                size: 28,
                color: Color(0xFFA1A1AA),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CarrierPrice extends StatelessWidget {
  const _CarrierPrice({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, maxLines: 2, overflow: TextOverflow.ellipsis),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: valueColor ?? Theme.of(context).colorScheme.onSurface,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}
