import '../models/product.dart';

enum SortOption { relevance, priceLowToHigh, priceHighToLow, ratingHighToLow }

extension SortOptionX on SortOption {
  String get label {
    switch (this) {
      case SortOption.relevance:
        return 'Relevance';
      case SortOption.priceLowToHigh:
        return 'Price: Low to High';
      case SortOption.priceHighToLow:
        return 'Price: High to Low';
      case SortOption.ratingHighToLow:
        return 'Rating';
    }
  }
}

/// Pure, framework-agnostic catalog search/filter/sort logic, kept
/// separate from widgets and state so it can be unit tested directly.
class CatalogQuery {
  final String searchText;
  final String? category;
  final double? minPrice;
  final double? maxPrice;
  final SortOption sort;

  const CatalogQuery({
    this.searchText = '',
    this.category,
    this.minPrice,
    this.maxPrice,
    this.sort = SortOption.relevance,
  });

  CatalogQuery copyWith({
    String? searchText,
    String? category,
    bool clearCategory = false,
    double? minPrice,
    double? maxPrice,
    SortOption? sort,
  }) {
    return CatalogQuery(
      searchText: searchText ?? this.searchText,
      category: clearCategory ? null : (category ?? this.category),
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      sort: sort ?? this.sort,
    );
  }

  List<Product> apply(List<Product> products) {
    var results = products.where((p) {
      final matchesText = searchText.trim().isEmpty ||
          p.name.toLowerCase().contains(searchText.trim().toLowerCase()) ||
          p.description.toLowerCase().contains(searchText.trim().toLowerCase());
      final matchesCategory = category == null || p.category == category;
      final matchesMin = minPrice == null || p.price >= minPrice!;
      final matchesMax = maxPrice == null || p.price <= maxPrice!;
      return matchesText && matchesCategory && matchesMin && matchesMax;
    }).toList();

    switch (sort) {
      case SortOption.relevance:
        break;
      case SortOption.priceLowToHigh:
        results.sort((a, b) => a.price.compareTo(b.price));
        break;
      case SortOption.priceHighToLow:
        results.sort((a, b) => b.price.compareTo(a.price));
        break;
      case SortOption.ratingHighToLow:
        results.sort((a, b) => b.rating.compareTo(a.rating));
        break;
    }
    return results;
  }
}
