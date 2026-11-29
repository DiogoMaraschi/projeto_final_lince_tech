import 'package:carousel_slider/carousel_slider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/formatters/display_formatters.dart';
import '../../l10n/app_localizations.dart';
import 'dashboard_controller.dart';
import 'widgets/carousel_item.dart';
import 'widgets/dashboard_card_item.dart';
import 'widgets/top_products_chart.dart';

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
    return _DashboardView(
      onOpenRecord: widget.onOpenRecord,
      onOpenPage: widget.onOpenPage,
    );
  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView({required this.onOpenRecord, required this.onOpenPage});

  final ValueChanged<int> onOpenRecord;
  final ValueChanged<int> onOpenPage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Consumer<DashboardController>(
      builder: (context, controller, child) {
        return Scaffold(
          appBar: AppBar(title: Text(l10n.dashboardTitle)),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 60,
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
                      title: l10n.profileTitle,
                      subtitle: l10n.dashboardViewPage,
                      icon: Icons.storefront_outlined,
                      onPressed: () => onOpenPage(3),
                    ),
                    CarouselItem(
                      title: l10n.productListTitle,
                      subtitle: l10n.dashboardViewList,
                      icon: Icons.inventory_2_outlined,
                      onPressed: () => onOpenRecord(0),
                    ),

                    CarouselItem(
                      title: l10n.customerListTitle,
                      subtitle: l10n.dashboardViewList,
                      icon: Icons.people_outline,
                      onPressed: () => onOpenRecord(1),
                    ),
                    CarouselItem(
                      title: l10n.orderListTitle,
                      subtitle: l10n.dashboardViewList,
                      icon: Icons.receipt_long_outlined,
                      onPressed: () => onOpenPage(1),
                    ),
                    CarouselItem(
                      title: l10n.carrierListTitle,
                      subtitle: l10n.dashboardViewList,
                      icon: Icons.local_shipping_outlined,
                      onPressed: () => onOpenRecord(2),
                    ),
                  ],
                  options: CarouselOptions(
                    enableInfiniteScroll: true,
                    autoPlay: true,
                    pauseAutoPlayInFiniteScroll: false,
                    padEnds: true,
                    viewportFraction: 0.53,
                    disableCenter: true,
                    autoPlayAnimationDuration: const Duration(
                      milliseconds: 800,
                    ),
                    height: 160,
                    autoPlayCurve: Curves.easeInOutBack,
                    aspectRatio: 1,
                    autoPlayInterval: const Duration(milliseconds: 2200),
                  ),
                ),

                SizedBox(height: 20),

                Container(
                  height: 44,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      l10n.dashboardMonthlySummary,
                      style: TextStyle(fontSize: 18, fontWeight: .w700),
                    ),
                  ),
                ),

                Consumer<DashboardController>(
                  builder: (context, controller, child) {
                    final ordersRemaing =
                        controller
                            .dashboardSummary
                            ?.ordersToDeliveryThisMonth ??
                        0;
                    final ordersDelivered =
                        controller.dashboardSummary?.ordersDeliveredThisMonth ??
                        0;
                    final estimatedRevenue =
                        controller.dashboardSummary?.estimatedRevenue ?? 0;

                    return controller.isLoading
                        ? Center(child: CircularProgressIndicator())
                        : Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: DashboardCardItem(
                                  title: ordersDelivered.toString(),
                                  subtitle: l10n.dashboardDeliveredOrders,
                                ),
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                flex: 1,
                                child: DashboardCardItem(
                                  title: ordersRemaing.toString(),
                                  subtitle: l10n.dashboardPendingOrders,
                                ),
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                flex: 2,
                                child: DashboardCardItem(
                                  title: DisplayFormatters.formatMoney(
                                    estimatedRevenue,
                                  ),
                                  subtitle: l10n.dashboardEstimatedRevenue,
                                ),
                              ),
                            ],
                          );
                  },
                ),

                SizedBox(height: 20),

                Container(
                  height: 44,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Produtos mais Vendidos',
                      style: TextStyle(fontSize: 18, fontWeight: .w700),
                    ),
                  ),
                ),

                TopProductsChart(
                  products: controller.dashboardSummary!.topSellingProducts,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
