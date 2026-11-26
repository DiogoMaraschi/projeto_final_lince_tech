import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../l10n/app_localizations.dart';
import '../../../main.dart';
import '../controllers/product_list_controller.dart';
import '../widgets/product_card.dart';
import 'product_details.dart';

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProductListController(
        getProductsUsecase: injection.getAllProductsUsecase,
      )..getAllProducts(),
      child: const _ProductListPage(),
    );
  }
}

class _ProductListPage extends StatelessWidget {
  const _ProductListPage();

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductListController>(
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
                      Text(l10n.productsLoadFailed),
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed: () => state.getAllProducts(),
                        child: Text(l10n.tryAgain),
                      ),
                    ],
                  ),
                )
              : state.products.isEmpty
              ? Center(child: Text(l10n.productListEmpty))
              : Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: TextField(
                      onChanged: state.search,
                      decoration: InputDecoration(
                        hintText: 'Buscar produto',
                        prefixIcon: const Icon(Icons.search),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: state.filteredProducts.length,
                        itemBuilder: (context, index) {
                          final product = state.filteredProducts[index];
                          return ProductCard(
                            product: product,
                            onTap: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      ProductDetailsPage(product: product),
                                ),
                              );
                              if (!context.mounted) return;

                              await state.getAllProducts();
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
                MaterialPageRoute(builder: (context) => ProductDetailsPage()),
              );
              if (!context.mounted) return;

              await state.getAllProducts();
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
