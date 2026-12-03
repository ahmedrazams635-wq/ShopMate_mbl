import 'package:flutter/material.dart';
import '../state/app_scope.dart';
import '../utils/catalog_query.dart';
import '../widgets/empty_state.dart';
import '../widgets/product_card.dart';
import 'product_details_screen.dart';

/// Search with text input, category/price filters, and sort options,
/// all backed by the shared [CatalogQuery] logic.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scope = AppScope.of(context);
    final products = scope.products;
    final wishlist = scope.wishlist;

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _controller,
          autofocus: false,
          decoration: const InputDecoration(
            hintText: 'Search products...',
            prefixIcon: Icon(Icons.search),
            border: InputBorder.none,
          ),
          onChanged: products.setSearchText,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.tune),
            tooltip: 'Filters',
            onPressed: () => _openFilterSheet(context, products.query, (
              category,
              min,
              max,
              sort,
            ) {
              products.setCategory(category);
              products.setPriceRange(min, max);
              products.setSort(sort);
            }),
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: Listenable.merge([products, wishlist]),
        builder: (context, _) {
          final results = products.results;
          if (results.isEmpty) {
            return EmptyState(
              icon: Icons.search_off,
              title: 'No matches found',
              message: 'Try a different search term or clear your filters.',
              actionLabel: 'Clear filters',
              onAction: () {
                _controller.clear();
                products.setSearchText('');
                products.resetFilters();
              },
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
            itemCount: results.length,
            itemBuilder: (context, index) {
              final product = results[index];
              return ProductCard(
                product: product,
                isWishlisted: wishlist.contains(product.id),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        ProductDetailsScreen(productId: product.id),
                  ),
                ),
                onWishlistToggle: () => wishlist.toggle(product.id),
              );
            },
          );
        },
      ),
    );
  }

  void _openFilterSheet(
    BuildContext context,
    CatalogQuery current,
    void Function(String?, double?, double?, SortOption) onApply,
  ) {
    String? category = current.category;
    double minPrice = current.minPrice ?? 0;
    double maxPrice = current.maxPrice ?? 200;
    SortOption sort = current.sort;
    final categories = AppScope.of(context).products.categories;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                20,
                20,
                20 + MediaQuery.of(context).viewInsets.bottom,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Filter & Sort',
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 16),
                    Text('Category', style: Theme.of(context).textTheme.titleSmall),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        ChoiceChip(
                          label: const Text('All'),
                          selected: category == null,
                          onSelected: (_) => setSheetState(() => category = null),
                        ),
                        ...categories.map((c) => ChoiceChip(
                              label: Text(c),
                              selected: category == c,
                              onSelected: (_) => setSheetState(() => category = c),
                            )),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text('Price range up to \$${maxPrice.round()}',
                        style: Theme.of(context).textTheme.titleSmall),
                    RangeSlider(
                      values: RangeValues(minPrice, maxPrice),
                      min: 0,
                      max: 200,
                      divisions: 40,
                      labels: RangeLabels(
                        '\$${minPrice.round()}',
                        '\$${maxPrice.round()}',
                      ),
                      onChanged: (values) => setSheetState(() {
                        minPrice = values.start;
                        maxPrice = values.end;
                      }),
                    ),
                    const SizedBox(height: 8),
                    Text('Sort by', style: Theme.of(context).textTheme.titleSmall),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: SortOption.values.map((option) {
                        return ChoiceChip(
                          label: Text(option.label),
                          selected: sort == option,
                          onSelected: (_) => setSheetState(() => sort = option),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: () {
                        onApply(category, minPrice, maxPrice, sort);
                        Navigator.of(context).pop();
                      },
                      child: const Text('Apply'),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
