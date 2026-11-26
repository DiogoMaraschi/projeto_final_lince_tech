import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../l10n/app_localizations.dart';
import '../../../main.dart';
import '../controllers/carrier_list_controller.dart';
import '../widgets/carrier_card.dart';
import 'carrier_details.dart';

class CarrierListPage extends StatelessWidget {
  const CarrierListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CarrierListController(
        getAllCarriersUsecase: injection.getAllCarriersUsecase,
      )..getAllCarriers(),
      child: const _CarrierListPage(),
    );
  }
}

class _CarrierListPage extends StatelessWidget {
  const _CarrierListPage();

  @override
  Widget build(BuildContext context) {
    return Consumer<CarrierListController>(
      builder: (context, state, child) {
        final l10n = AppLocalizations.of(context)!;
        return Scaffold(
          body: state.isLoading
              ? Center(child: CircularProgressIndicator())
              : state.error != null
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(l10n.carriersLoadFailed),
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed: () => state.getAllCarriers(),
                        child: Text(l10n.tryAgain),
                      ),
                    ],
                  ),
                )
              : state.carriers.isEmpty
              ? Center(child: Text(l10n.carrierListEmpty))
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: TextField(
                        onChanged: state.search,
                        decoration: InputDecoration(
                          hintText: 'Buscar transportadora',
                          prefixIcon: const Icon(Icons.search),
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: state.filteredCarriers.length,
                        itemBuilder: (context, index) {
                          final carrier = state.filteredCarriers[index];
                          return CarrierCard(
                            carrier: carrier,
                            onTap: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      CarrierDetailsPage(carrier: carrier),
                                ),
                              );
                              if (!context.mounted) return;

                              await state.getAllCarriers();
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
          floatingActionButton: FloatingActionButton(
            heroTag: null,
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CarrierDetailsPage()),
              );
              if (!context.mounted) return;

              await state.getAllCarriers();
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
