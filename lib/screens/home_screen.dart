import 'package:flutter/material.dart';
import '../models/product.dart';
import '../state/app_scope.dart';
import '../widgets/category_chip_row.dart';
import '../widgets/product_card.dart';
import 'product_details_screen.dart';

/// The catalog landing screen: category chips + a responsive product
/// grid, reflecting the current [ProductProvider] filter state.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = AppScope.of(context);
    final products = scope.products;
    final wishlist = scope.wishlist;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ShopMate'),
        actions: [
          IconButton(
            icon: const Icon(Icons.storefront_outlined),
            tooltip: 'ShopMate',
            onPressed: () {},
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: Listenable.merge([products, wishlist]),
        builder: (context, _) {
          final results = products.results;
          return Column(
            children: [
              const SizedBox(height: 8),
              CategoryChipRow(
                categories: products.categories,
                selected: products.query.category,
                onSelected: products.setCategory,
              ),
              const SizedBox(height: 8),
              Expanded(
                child: results.isEmpty
                    ? const _NoResults()
                    : GridView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.66,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                        ),
                        itemCount: results.length,
                        itemBuilder: (context, index) {
                          final Product product = results[index];
                          return ProductCard(
                            product: product,
                            isWishlisted: wishlist.contains(product.id),
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) =>
                                    ProductDetailsScreen(productId: product.id),
                              ),
                            ),
                            onWishlistToggle: () =>
                                wishlist.toggle(product.id),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _NoResults extends StatelessWidget {
  const _NoResults();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'No products in this category yet.',
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}
