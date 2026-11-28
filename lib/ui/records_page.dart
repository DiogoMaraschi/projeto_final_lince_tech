import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'carrier/pages/carrier_list.dart';
import 'customer/pages/customer_list.dart';
import 'product/pages/product_list.dart';

class RecordsPage extends StatelessWidget {
  const RecordsPage({super.key, required this.tabController});

  final TabController tabController;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.navRecords),
        bottom: TabBar(
          controller: tabController,
          isScrollable: true,
          tabs: [
            Tab(text: l10n.productListTitle),
            Tab(text: l10n.customerListTitle),
            Tab(text: l10n.carrierListTitle),
          ],
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: const [ProductListPage(), CustomerListPage(), CarrierListPage()],
      ),
    );
  }
}
