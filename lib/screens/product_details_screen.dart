import 'package:flutter/material.dart';
import '../models/product.dart';
import '../state/app_scope.dart';
import '../utils/currency.dart';
import '../widgets/product_tile_image.dart';
import '../widgets/quantity_selector.dart';
import '../widgets/rating_stars.dart';

/// Full product detail view: description, size/color pickers,
/// quantity selector, and add-to-cart / wishlist actions.
class ProductDetailsScreen extends StatefulWidget {
  final String productId;
  const ProductDetailsScreen({super.key, required this.productId});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  String? _selectedSize;
  String? _selectedColor;
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final scope = AppScope.of(context);
    final Product? product = scope.products.byId(widget.productId);

    if (product == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Product not found.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name, overflow: TextOverflow.ellipsis),
        actions: [
          AnimatedBuilder(
            animation: scope.wishlist,
            builder: (context, _) {
              final isWishlisted = scope.wishlist.contains(product.id);
              return IconButton(
                icon: Icon(
                  isWishlisted ? Icons.favorite : Icons.favorite_border,
                  color: isWishlisted ? Colors.red : null,
                ),
                onPressed: () => scope.wishlist.toggle(product.id),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AspectRatio(
            aspectRatio: 1.3,
            child: ProductTileImage(product: product, iconSize: 72),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Chip(label: Text(product.category)),
              const Spacer(),
              RatingStars(
                rating: product.rating,
                ratingCount: product.ratingCount,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(product.name, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 6),
          Text(
            formatCurrency(product.price),
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 14),
          Text(product.description, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 16),
          if (product.sizes.isNotEmpty) ...[
            Text('Size', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: product.sizes.map((size) {
                return ChoiceChip(
                  label: Text(size),
                  selected: _selectedSize == size,
                  onSelected: (_) => setState(() => _selectedSize = size),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
          ],
          if (product.colors.isNotEmpty) ...[
            Text('Color', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: product.colors.map((color) {
                return ChoiceChip(
                  label: Text(color),
                  selected: _selectedColor == color,
                  onSelected: (_) => setState(() => _selectedColor = color),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
          ],
          Row(
            children: [
              Text('Quantity', style: Theme.of(context).textTheme.titleSmall),
              const Spacer(),
              QuantitySelector(
                quantity: _quantity,
                onChanged: (q) => setState(() => _quantity = q),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            product.inStock
                ? '${product.stock} in stock'
                : 'Currently out of stock',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: product.inStock
                      ? Colors.green[700]
                      : Theme.of(context).colorScheme.error,
                ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: FilledButton.icon(
            icon: const Icon(Icons.add_shopping_cart),
            label: const Text('Add to Cart'),
            onPressed: !product.inStock ? null : () => _addToCart(context, product),
          ),
        ),
      ),
    );
  }

  Future<void> _addToCart(BuildContext context, Product product) async {
    if (product.sizes.isNotEmpty && _selectedSize == null) {
      _showSnack(context, 'Please select a size.');
      return;
    }
    if (product.colors.isNotEmpty && _selectedColor == null) {
      _showSnack(context, 'Please select a color.');
      return;
    }
    final cart = AppScope.of(context).cart;
    await cart.addProduct(
      product,
      quantity: _quantity,
      size: _selectedSize,
      color: _selectedColor,
    );
    if (context.mounted) {
      _showSnack(context, '${product.name} added to cart.');
    }
  }

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message), duration: const Duration(seconds: 2)));
  }
}
