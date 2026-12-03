import 'package:flutter/material.dart';
import '../state/app_scope.dart';
import '../widgets/empty_state.dart';
import '../widgets/product_card.dart';
import 'product_details_screen.dart';

/// Grid of wishlisted products, sourced live from [ProductProvider]
/// by ID so it always reflects current catalog data.
class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = AppScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist')),
      body: AnimatedBuilder(
        animation: scope.wishlist,
        builder: (context, _) {
          final products = scope.wishlist.productIds
              .map(scope.products.byId)
              .where((p) => p != null)
              .map((p) => p!)
              .toList();

          if (products.isEmpty) {
            return const EmptyState(
              icon: Icons.favorite_border,
              title: 'Your wishlist is empty',
              message: 'Tap the heart on any product to save it for later.',
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.66,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return ProductCard(
                product: product,
                isWishlisted: true,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        ProductDetailsScreen(productId: product.id),
                  ),
                ),
                onWishlistToggle: () => scope.wishlist.toggle(product.id),
              );
            },
          );
        },
      ),
    );
  }
}
