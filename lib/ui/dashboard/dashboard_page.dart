import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import 'dashboard_controller.dart';
import 'widgets/carousel_item.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({
    super.key,
    required this.onOpenRecord,
    required this.onOpenPage,
  });

  final ValueChanged<int> onOpenRecord;
  final ValueChanged<int> onOpenPage;

  @override
  State<DashboardPage> createState() => _DashboardPage();
}

class _DashboardPage extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DashboardController(),
      child: _DashboardView(
        onOpenRecord: widget.onOpenRecord,
        onOpenPage: widget.onOpenPage,
      ),
    );
  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView({
    required this.onOpenRecord,
    required this.onOpenPage,
  });

  final ValueChanged<int> onOpenRecord;
  final ValueChanged<int> onOpenPage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Consumer<DashboardController>(
      builder: (context, controller, child) {
        return Scaffold(
          appBar: AppBar(title: const Text('Dashboard')),
          body: Padding(
            padding: const EdgeInsets.all(12),
            child: Center(
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 68,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {},
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(Icons.add, size: 32),
                          const SizedBox(width: 8),
                          Text(
                            l10n.orderTitleNew,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  CarouselSlider(
                    items: [
                      CarouselItem(
                        title: 'Perfil',
                        subtitle: 'Ver Página',
                        icon: Icons.storefront_outlined,
                        onPressed: () => onOpenPage(3),
                      ),
                      CarouselItem(
                        title: 'Produtos',
                        subtitle: 'Ver Lista',
                        icon: Icons.inventory_2_outlined,
                        onPressed: () => onOpenRecord(0),
                      ),

                      CarouselItem(
                        title: 'Clientes',
                        subtitle: 'Ver Lista',
                        icon: Icons.people_outline,
                        onPressed: () => onOpenRecord(1),
                      ),
                      CarouselItem(
                        title: 'Pedidos',
                        subtitle: 'Ver Lista',
                        icon: Icons.receipt_long_outlined,
                        onPressed: () => onOpenPage(1),
                      ),
                      CarouselItem(
                        title: 'Transportadoras',
                        subtitle: 'Ver Lista',
                        icon: Icons.local_shipping_outlined,
                        onPressed: () => onOpenRecord(2),
                      ),
                    ],
                    options: CarouselOptions(
                      autoPlay: true,
                      autoPlayAnimationDuration: const Duration(
                        milliseconds: 800,
                      ),
                      height: 150,
                      viewportFraction: 0.65,
                      autoPlayCurve: Curves.easeInOutBack,
                      padEnds: false,
                      aspectRatio: 1,
                      autoPlayInterval: const Duration(milliseconds: 2200),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
