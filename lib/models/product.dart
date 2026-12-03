import 'package:flutter/material.dart';

/// A purchasable product in the ShopMate catalog.
///
/// Products don't ship with remote images — each one renders as a
/// deterministic colored tile with an icon, generated from
/// [accentColor] and [icon], so the app never depends on network
/// access to show its catalog.
class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final double rating;
  final int ratingCount;
  final List<String> sizes;
  final List<String> colors;
  final int stock;
  final IconData icon;
  final Color accentColor;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.rating,
    required this.ratingCount,
    required this.stock,
    required this.icon,
    required this.accentColor,
    this.sizes = const [],
    this.colors = const [],
  });

  bool get hasVariants => sizes.isNotEmpty || colors.isNotEmpty;

  bool get inStock => stock > 0;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'price': price,
        'category': category,
        'rating': rating,
        'ratingCount': ratingCount,
        'sizes': sizes,
        'colors': colors,
        'stock': stock,
      };
}
