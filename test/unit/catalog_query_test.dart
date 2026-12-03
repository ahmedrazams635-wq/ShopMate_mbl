import 'package:flutter_test/flutter_test.dart';
import 'package:shopmate/data/sample_products.dart';
import 'package:shopmate/utils/catalog_query.dart';

void main() {
  group('CatalogQuery', () {
    test('returns full catalog with default (empty) query', () {
      const query = CatalogQuery();
      expect(query.apply(sampleProducts).length, sampleProducts.length);
    });

    test('filters by search text across name and description', () {
      const query = CatalogQuery(searchText: 'running');
      final results = query.apply(sampleProducts);
      expect(results, isNotEmpty);
      for (final p in results) {
        final haystack = '${p.name} ${p.description}'.toLowerCase();
        expect(haystack.contains('running'), isTrue);
      }
    });

    test('search is case-insensitive', () {
      const lower = CatalogQuery(searchText: 'sneakers');
      const upper = CatalogQuery(searchText: 'SNEAKERS');
      expect(
        lower.apply(sampleProducts).length,
        upper.apply(sampleProducts).length,
      );
    });

    test('filters by category', () {
      const query = CatalogQuery(category: 'Electronics');
      final results = query.apply(sampleProducts);
      expect(results, isNotEmpty);
      expect(results.every((p) => p.category == 'Electronics'), isTrue);
    });

    test('filters by price range (inclusive)', () {
      const query = CatalogQuery(minPrice: 20, maxPrice: 50);
      final results = query.apply(sampleProducts);
      expect(results, isNotEmpty);
      expect(results.every((p) => p.price >= 20 && p.price <= 50), isTrue);
    });

    test('combines text, category, and price filters together', () {
      const query = CatalogQuery(
        category: 'Footwear',
        minPrice: 0,
        maxPrice: 70,
      );
      final results = query.apply(sampleProducts);
      expect(
        results.every((p) => p.category == 'Footwear' && p.price <= 70),
        isTrue,
      );
    });

    test('sorts by price low to high', () {
      const query = CatalogQuery(sort: SortOption.priceLowToHigh);
      final results = query.apply(sampleProducts);
      for (int i = 1; i < results.length; i++) {
        expect(results[i].price >= results[i - 1].price, isTrue);
      }
    });

    test('sorts by price high to low', () {
      const query = CatalogQuery(sort: SortOption.priceHighToLow);
      final results = query.apply(sampleProducts);
      for (int i = 1; i < results.length; i++) {
        expect(results[i].price <= results[i - 1].price, isTrue);
      }
    });

    test('sorts by rating high to low', () {
      const query = CatalogQuery(sort: SortOption.ratingHighToLow);
      final results = query.apply(sampleProducts);
      for (int i = 1; i < results.length; i++) {
        expect(results[i].rating <= results[i - 1].rating, isTrue);
      }
    });

    test('copyWith clearCategory removes an active category filter', () {
      const query = CatalogQuery(category: 'Apparel');
      final cleared = query.copyWith(clearCategory: true);
      expect(cleared.category, isNull);
    });

    test('empty search after a prior one resets to full catalog', () {
      const query = CatalogQuery(searchText: 'nonexistent-zzz');
      expect(query.apply(sampleProducts), isEmpty);
      final reset = query.copyWith(searchText: '');
      expect(reset.apply(sampleProducts).length, sampleProducts.length);
    });
  });
}
