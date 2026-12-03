import 'package:flutter/foundation.dart';
import '../data/sample_products.dart';
import '../models/product.dart';
import '../utils/catalog_query.dart';

/// Owns the product catalog plus the current search/filter/sort state
/// for the Home and Search screens.
class ProductProvider extends ChangeNotifier {
  final List<Product> _catalog = List.unmodifiable(sampleProducts);
  CatalogQuery _query = const CatalogQuery();

  List<Product> get catalog => _catalog;
  List<String> get categories => sampleCategories;
  CatalogQuery get query => _query;

  List<Product> get results => _query.apply(_catalog);

  Product? byId(String id) {
    for (final p in _catalog) {
      if (p.id == id) return p;
    }
    return null;
  }

  void setSearchText(String text) {
    _query = _query.copyWith(searchText: text);
    notifyListeners();
  }

  void setCategory(String? category) {
    _query = category == null
        ? _query.copyWith(clearCategory: true)
        : _query.copyWith(category: category);
    notifyListeners();
  }

  void setPriceRange(double? min, double? max) {
    _query = CatalogQuery(
      searchText: _query.searchText,
      category: _query.category,
      minPrice: min,
      maxPrice: max,
      sort: _query.sort,
    );
    notifyListeners();
  }

  void setSort(SortOption sort) {
    _query = _query.copyWith(sort: sort);
    notifyListeners();
  }

  void resetFilters() {
    _query = CatalogQuery(searchText: _query.searchText);
    notifyListeners();
  }
}
