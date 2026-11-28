import 'dart:ffi';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../entities/order/order_item.dart';
import '../../l10n/app_localizations.dart';
import 'dashboard_controller.dart';
import 'widgets/carousel_item.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPage();
}

class _DashboardPage extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DashboardController(),
      child: const _DashboardView(),
    );
  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView();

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
                    height: 50,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {},
                      child: Text(
                        l10n.orderTitleNew,
                        style: TextStyle(fontSize: 22, fontWeight: .w600),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  CarouselSlider(
                    items: [
                      CarouselItem(
                        title: 'Produtos',
                        subtitle: 'Ver Lista',
                        icon: Icons.inventory_2_outlined,
                      ),
                      CarouselItem(
                        title: 'Perfil',
                        subtitle: 'Ver Página',
                        icon: Icons.storefront_outlined,
                      ),
                      CarouselItem(
                        title: 'Clientes',
                        subtitle: 'Ver Lista',
                        icon: Icons.people_outline,
                      ),
                      CarouselItem(
                        title: 'Pedidos',
                        subtitle: 'Ver Lista',
                        icon: Icons.receipt_long_outlined,
                      ),
                      CarouselItem(
                        title: 'Transportadoras',
                        subtitle: 'Ver Lista',
                        icon: Icons.local_shipping_outlined,
                      ),
                    ],
                    options: CarouselOptions(
                      autoPlay: true,
                      autoPlayAnimationDuration: const Duration(
                        milliseconds: 1000,
                      ),
                      height: 170,
                      viewportFraction: 0.7,
                      enableInfiniteScroll: false,
                      autoPlayCurve: Curves.easeInOutBack,
                      padEnds: false,
                      aspectRatio: 1,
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
