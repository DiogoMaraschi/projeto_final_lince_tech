import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';

import '../main.dart';
import 'dashboard/dashboard_controller.dart';
import 'dashboard/dashboard_page.dart';
import 'order/list/pages/order_list/order_list.dart';
import 'profile/pages/profile.dart';
import 'records_page.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key, this.selectedIndex = 0});

  final int selectedIndex;

  @override
  State<NavigationPage> createState() => _NavigationPage();
}

class _NavigationPage extends State<NavigationPage>
    with SingleTickerProviderStateMixin {
  late int _selectedIndex;
  late final TabController _recordsTabController;

  List<Widget> get _pages => [
    DashboardPage(onOpenRecord: _openRecord, onOpenPage: _openPage),
    OrderListPage(),
    RecordsPage(tabController: _recordsTabController),
    ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;
    _recordsTabController = TabController(length: 3, vsync: this);
  }

  void _openRecord(int tabIndex) {
    setState(() => _selectedIndex = 2);
    _recordsTabController.animateTo(tabIndex);
  }

  void _openPage(int pageIndex) {
    setState(() => _selectedIndex = pageIndex);
  }

  @override
  void dispose() {
    _recordsTabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ChangeNotifierProvider(
      create: (context) => DashboardController(
        getAllDashboardSummaryUsecase: injection.getAllDashboardSummaryUsecase,
      )..getAllSummaries(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            body: IndexedStack(index: _selectedIndex, children: _pages),

            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) {
                final wasDashboardSelected = _selectedIndex == 0;

                setState(() {
                  _selectedIndex = index;

                });

                if (index == 0 && !wasDashboardSelected) {
                  context.read<DashboardController>().getAllSummaries();
                }
              },
              destinations: [
                NavigationDestination(
                  icon: Icon(Icons.home),
                  selectedIcon: Icon(Icons.home_outlined),
                  label: l10n.navHome,
                ),
                NavigationDestination(
                  icon: Icon(Icons.receipt),
                  selectedIcon: Icon(Icons.receipt_outlined),
                  label: l10n.navOrders,
                ),
                NavigationDestination(
                  icon: Icon(Icons.inventory_2),
                  selectedIcon: Icon(Icons.inventory_2_outlined),
                  label: l10n.navRecords,
                ),
                NavigationDestination(
                  icon: Icon(Icons.storefront),
                  selectedIcon: Icon(Icons.storefront_outlined),
                  label: l10n.navStore,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
