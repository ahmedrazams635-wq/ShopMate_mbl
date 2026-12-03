import 'package:flutter/material.dart';
import '../models/product.dart';

/// Renders a product's "image" as a colored gradient tile with a
/// centered icon — the app never depends on remote image loading.
class ProductTileImage extends StatelessWidget {
  final Product product;
  final double? iconSize;
  final BorderRadius? borderRadius;

  const ProductTileImage({
    super.key,
    required this.product,
    this.iconSize,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              product.accentColor.withValues(alpha: 0.85),
              product.accentColor.withValues(alpha: 0.55),
            ],
          ),
        ),
        child: Center(
          child: Icon(
            product.icon,
            size: iconSize ?? 48,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
