import 'package:flutter/material.dart';
import '../models/product.dart';

/// 24 realistic sample products across 6 categories. No network
/// images are used — each product renders as a colored tile with an
/// icon (see [Product.accentColor]/[Product.icon]), so the catalog
/// works fully offline.
final List<Product> sampleProducts = [
  // Footwear
  const Product(
    id: 'p001',
    name: 'Aero Runner Sneakers',
    description:
        'Lightweight running sneakers with breathable mesh uppers and '
        'responsive cushioned soles — built for daily training miles.',
    price: 89.99,
    category: 'Footwear',
    rating: 4.5,
    ratingCount: 342,
    stock: 18,
    icon: Icons.directions_run,
    accentColor: Color(0xFF2563EB),
    sizes: ['6', '7', '8', '9', '10', '11'],
    colors: ['Black', 'White', 'Navy'],
  ),
  const Product(
    id: 'p002',
    name: 'Urban Street High-Tops',
    description:
        'Classic canvas high-top sneakers with a padded collar and '
        'rubber sole, perfect for everyday streetwear looks.',
    price: 64.50,
    category: 'Footwear',
    rating: 4.2,
    ratingCount: 198,
    stock: 25,
    icon: Icons.directions_walk,
    accentColor: Color(0xFFEF4444),
    sizes: ['6', '7', '8', '9', '10'],
    colors: ['Red', 'Black'],
  ),
  const Product(
    id: 'p003',
    name: 'Trailblazer Hiking Boots',
    description:
        'Waterproof leather hiking boots with reinforced ankle support '
        'and an aggressive lug sole for rugged terrain.',
    price: 129.00,
    category: 'Footwear',
    rating: 4.7,
    ratingCount: 211,
    stock: 12,
    icon: Icons.terrain,
    accentColor: Color(0xFF78350F),
    sizes: ['8', '9', '10', '11', '12'],
    colors: ['Brown'],
  ),
  const Product(
    id: 'p004',
    name: 'Summer Slide Sandals',
    description:
        'Soft EVA foam slide sandals with a contoured footbed for '
        'all-day poolside and beach comfort.',
    price: 24.99,
    category: 'Footwear',
    rating: 4.0,
    ratingCount: 156,
    stock: 40,
    icon: Icons.beach_access,
    accentColor: Color(0xFF06B6D4),
    sizes: ['6', '7', '8', '9', '10'],
    colors: ['Blue', 'Black', 'Grey'],
  ),

  // Apparel
  const Product(
    id: 'p005',
    name: 'Classic Denim Jacket',
    description:
        'Mid-weight cotton denim jacket with a timeless fit, button '
        'front, and chest pockets — a wardrobe staple.',
    price: 74.00,
    category: 'Apparel',
    rating: 4.4,
    ratingCount: 267,
    stock: 20,
    icon: Icons.checkroom,
    accentColor: Color(0xFF3B82F6),
    sizes: ['S', 'M', 'L', 'XL'],
    colors: ['Indigo', 'Light Wash'],
  ),
  const Product(
    id: 'p006',
    name: 'Everyday Crew T-Shirt',
    description:
        'Soft combed-cotton crew neck tee with a relaxed fit, available '
        'in a rotating set of seasonal colors.',
    price: 19.99,
    category: 'Apparel',
    rating: 4.3,
    ratingCount: 512,
    stock: 85,
    icon: Icons.dry_cleaning,
    accentColor: Color(0xFF10B981),
    sizes: ['XS', 'S', 'M', 'L', 'XL', 'XXL'],
    colors: ['White', 'Black', 'Heather Grey', 'Olive'],
  ),
  const Product(
    id: 'p007',
    name: 'Performance Fleece Hoodie',
    description:
        'Brushed-fleece pullover hoodie with a kangaroo pocket and '
        'ribbed cuffs for warmth without the bulk.',
    price: 54.99,
    category: 'Apparel',
    rating: 4.6,
    ratingCount: 389,
    stock: 30,
    icon: Icons.ac_unit,
    accentColor: Color(0xFF6366F1),
    sizes: ['S', 'M', 'L', 'XL'],
    colors: ['Charcoal', 'Maroon', 'Navy'],
  ),
  const Product(
    id: 'p008',
    name: 'Tailored Chino Trousers',
    description:
        'Slim-tapered chinos in a stretch cotton blend, finished with '
        'a flat front and clean topstitching.',
    price: 48.00,
    category: 'Apparel',
    rating: 4.1,
    ratingCount: 143,
    stock: 22,
    icon: Icons.accessibility_new,
    accentColor: Color(0xFF92400E),
    sizes: ['28', '30', '32', '34', '36'],
    colors: ['Khaki', 'Navy', 'Black'],
  ),
  const Product(
    id: 'p009',
    name: 'Rainproof Windbreaker',
    description:
        'Packable windbreaker jacket with taped seams and a '
        'water-resistant shell, folds into its own pocket.',
    price: 59.99,
    category: 'Apparel',
    rating: 4.3,
    ratingCount: 97,
    stock: 15,
    icon: Icons.umbrella,
    accentColor: Color(0xFFF59E0B),
    sizes: ['S', 'M', 'L', 'XL'],
    colors: ['Yellow', 'Black'],
  ),

  // Electronics
  const Product(
    id: 'p010',
    name: 'Pulse Wireless Earbuds',
    description:
        'True wireless earbuds with active noise cancellation, 28-hour '
        'total battery life, and a secure in-ear fit.',
    price: 79.99,
    category: 'Electronics',
    rating: 4.6,
    ratingCount: 874,
    stock: 50,
    icon: Icons.headphones,
    accentColor: Color(0xFF111827),
    colors: ['Black', 'White'],
  ),
  const Product(
    id: 'p011',
    name: 'FitTrack Pro Smartwatch',
    description:
        'Fitness smartwatch with heart-rate monitoring, GPS, 7-day '
        'battery life, and a scratch-resistant display.',
    price: 149.99,
    category: 'Electronics',
    rating: 4.4,
    ratingCount: 456,
    stock: 28,
    icon: Icons.watch,
    accentColor: Color(0xFF059669),
    colors: ['Black', 'Rose Gold'],
  ),
  const Product(
    id: 'p012',
    name: 'PowerBeam 10000mAh Power Bank',
    description:
        'Compact fast-charging power bank with dual USB-C ports, '
        'enough capacity for 2+ full phone charges.',
    price: 34.99,
    category: 'Electronics',
    rating: 4.2,
    ratingCount: 302,
    stock: 60,
    icon: Icons.battery_charging_full,
    accentColor: Color(0xFF7C3AED),
  ),
  const Product(
    id: 'p013',
    name: 'EchoWave Bluetooth Speaker',
    description:
        'Portable Bluetooth speaker with 360° sound, IPX6 water '
        'resistance, and a 16-hour battery.',
    price: 44.99,
    category: 'Electronics',
    rating: 4.5,
    ratingCount: 221,
    stock: 35,
    icon: Icons.speaker,
    accentColor: Color(0xFFDC2626),
    colors: ['Black', 'Teal', 'Red'],
  ),
  const Product(
    id: 'p014',
    name: 'ClearView 27" Monitor',
    description:
        'Full-HD IPS monitor with slim bezels, 75Hz refresh rate, and '
        'adjustable tilt stand for home office setups.',
    price: 179.00,
    category: 'Electronics',
    rating: 4.3,
    ratingCount: 88,
    stock: 10,
    icon: Icons.desktop_windows,
    accentColor: Color(0xFF0EA5E9),
  ),

  // Home & Kitchen
  const Product(
    id: 'p015',
    name: 'BrewMaster Drip Coffee Maker',
    description:
        '12-cup programmable coffee maker with a reusable filter and '
        'keep-warm plate for a fresh pot any time.',
    price: 54.00,
    category: 'Home & Kitchen',
    rating: 4.4,
    ratingCount: 176,
    stock: 14,
    icon: Icons.coffee_maker,
    accentColor: Color(0xFF92400E),
  ),
  const Product(
    id: 'p016',
    name: 'ChopPro 8-Piece Knife Set',
    description:
        'High-carbon stainless steel knife set with a bamboo block, '
        'covering every everyday kitchen cutting task.',
    price: 69.99,
    category: 'Home & Kitchen',
    rating: 4.6,
    ratingCount: 209,
    stock: 16,
    icon: Icons.restaurant,
    accentColor: Color(0xFF475569),
  ),
  const Product(
    id: 'p017',
    name: 'CozyGlow LED Table Lamp',
    description:
        'Dimmable LED table lamp with 3 color temperatures and a '
        'touch-sensitive base — easy on the eyes at night.',
    price: 29.99,
    category: 'Home & Kitchen',
    rating: 4.1,
    ratingCount: 134,
    stock: 45,
    icon: Icons.lightbulb,
    accentColor: Color(0xFFFBBF24),
  ),
  const Product(
    id: 'p018',
    name: 'PlushRest Memory Foam Pillow',
    description:
        'Contoured memory foam pillow with a cooling gel layer and '
        'breathable washable cover for better sleep.',
    price: 39.99,
    category: 'Home & Kitchen',
    rating: 4.3,
    ratingCount: 267,
    stock: 38,
    icon: Icons.bed,
    accentColor: Color(0xFF8B5CF6),
  ),
  const Product(
    id: 'p019',
    name: 'FreshAir 3-Speed Tower Fan',
    description:
        'Slim oscillating tower fan with 3 speeds, a quiet night mode, '
        'and a remote control for whole-room cooling.',
    price: 64.99,
    category: 'Home & Kitchen',
    rating: 4.0,
    ratingCount: 91,
    stock: 20,
    icon: Icons.air,
    accentColor: Color(0xFF14B8A6),
  ),

  // Accessories
  const Product(
    id: 'p020',
    name: 'TrailLite 28L Backpack',
    description:
        'Durable everyday backpack with a padded laptop sleeve, '
        'multiple organizer pockets, and breathable back panel.',
    price: 49.99,
    category: 'Accessories',
    rating: 4.5,
    ratingCount: 318,
    stock: 24,
    icon: Icons.backpack,
    accentColor: Color(0xFF1D4ED8),
    colors: ['Black', 'Grey', 'Navy'],
  ),
  const Product(
    id: 'p021',
    name: 'Horizon Polarized Sunglasses',
    description:
        'UV400 polarized sunglasses with a lightweight frame and '
        'anti-glare lenses for everyday outdoor wear.',
    price: 32.00,
    category: 'Accessories',
    rating: 4.2,
    ratingCount: 145,
    stock: 50,
    icon: Icons.wb_sunny,
    accentColor: Color(0xFFF97316),
    colors: ['Black', 'Tortoise'],
  ),
  const Product(
    id: 'p022',
    name: 'Heritage Leather Wallet',
    description:
        'Slim bifold wallet in genuine leather with RFID-blocking card '
        'slots and a coin pocket.',
    price: 27.99,
    category: 'Accessories',
    rating: 4.4,
    ratingCount: 201,
    stock: 33,
    icon: Icons.account_balance_wallet,
    accentColor: Color(0xFF713F12),
    colors: ['Brown', 'Black'],
  ),

  // Sports & Outdoors
  const Product(
    id: 'p023',
    name: 'FlexFit Yoga Mat',
    description:
        'Extra-thick non-slip yoga mat with carry strap, ideal for '
        'yoga, pilates, and home workouts.',
    price: 25.99,
    category: 'Sports & Outdoors',
    rating: 4.6,
    ratingCount: 289,
    stock: 55,
    icon: Icons.self_improvement,
    accentColor: Color(0xFFEC4899),
    colors: ['Purple', 'Teal', 'Black'],
  ),
  const Product(
    id: 'p024',
    name: 'HydroFlow 32oz Water Bottle',
    description:
        'Insulated stainless-steel water bottle that keeps drinks cold '
        'for 24 hours or hot for 12.',
    price: 22.99,
    category: 'Sports & Outdoors',
    rating: 4.7,
    ratingCount: 412,
    stock: 70,
    icon: Icons.local_drink,
    accentColor: Color(0xFF0891B2),
    colors: ['Steel', 'Black', 'Coral'],
  ),
];

/// All distinct category names, in a sensible display order.
List<String> get sampleCategories {
  final seen = <String>[];
  for (final p in sampleProducts) {
    if (!seen.contains(p.category)) seen.add(p.category);
  }
  return seen;
}
