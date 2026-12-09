import 'package:flutter/material.dart';
import '../../data/repositories/catalog_repository.dart';
import '../../domain/models/product.dart';
import '../../state/kidscamp_store.dart';
import '../../theme/kidscamp_theme.dart';
import '../widgets/footer_section.dart';
import '../widgets/product_card.dart';
import '../widgets/product_modal.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({
    super.key,
    required this.store,
    required this.category,
    this.searchQuery = '',
  });

  final KidsCampStore store;
  final String category;
  final String searchQuery;

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final Set<String> _selectedBrands = <String>{};
  int? _maxPrice;
  ProductSortOption _sortBy = ProductSortOption.recommended;

  @override
  void didUpdateWidget(covariant CategoryScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.category != widget.category ||
        oldWidget.searchQuery != widget.searchQuery) {
      _selectedBrands.clear();
      _maxPrice = null;
      _sortBy = ProductSortOption.recommended;
    }
  }

  void _toggleBrand(String brand) {
    setState(() {
      if (_selectedBrands.contains(brand)) {
        _selectedBrands.remove(brand);
      } else {
        _selectedBrands.add(brand);
      }
    });
  }

  void _clearAll() {
    setState(() {
      _selectedBrands.clear();
      _maxPrice = null;
    });
  }

  void _openMobileFilterSheet(
    BuildContext context,
    List<String> availableBrands,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          final baseProducts = widget.store.catalog.productsFor(
            category: widget.category,
            searchQuery: widget.searchQuery,
          );
          final filteredCount = widget.store.catalog
              .filterAndSort(
                base: baseProducts,
                selectedBrands: _selectedBrands,
                maxPrice: _maxPrice,
                sortBy: _sortBy,
              )
              .length;

          return DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.72,
            minChildSize: 0.45,
            maxChildSize: 0.92,
            builder: (_, scrollCtrl) => Column(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 14, 10, 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      const Text(
                        'Filter Products',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          color: KidsCampColors.textPrimary,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    controller: scrollCtrl,
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    children: <Widget>[
                      _FilterContent(
                        availableBrands: availableBrands,
                        selectedBrands: _selectedBrands,
                        onToggleBrand: (b) {
                          _toggleBrand(b);
                          setModalState(() {});
                        },
                        maxPrice: _maxPrice,
                        onSelectMaxPrice: (p) {
                          setState(() => _maxPrice = p);
                          setModalState(() {});
                        },
                        onClearAll: () {
                          _clearAll();
                          setModalState(() {});
                        },
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      style: KidsCampButtons.pink(),
                      child: Text(
                        'APPLY FILTERS ($filteredCount)',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final catalog = widget.store.catalog;
    final baseProducts = catalog.productsFor(
      category: widget.category,
      searchQuery: widget.searchQuery,
    );
    final availableBrands =
        baseProducts.map((p) => p.brand).toSet().toList(growable: false);
    final filteredProducts = catalog.filterAndSort(
      base: baseProducts,
      selectedBrands: _selectedBrands,
      maxPrice: _maxPrice,
      sortBy: _sortBy,
    );

    final isSearch = widget.searchQuery.trim().isNotEmpty;
    final title = isSearch
        ? 'Search: "${widget.searchQuery}"'
        : catalog.metaFor(widget.category).title;

    final activeFilterCount =
        _selectedBrands.length + (_maxPrice != null ? 1 : 0);

    return ListenableBuilder(
      listenable: widget.store,
      builder: (context, _) {
        return ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1600),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final w = constraints.maxWidth;
                    final isMobile = w < 768;
                    final gridCols = w >= 1220
                        ? 5
                        : w >= 960
                            ? 4
                            : w >= 768
                                ? 3
                                : 2;
                    final sidebarWidth = w >= 960 ? 240.0 : 200.0;

                    return Padding(
                      padding: EdgeInsets.fromLTRB(
                        isMobile ? 16 : 28,
                        isMobile ? 16 : 20,
                        isMobile ? 16 : 28,
                        isMobile ? 48 : 60,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          // Breadcrumb
                          Row(
                            children: <Widget>[
                              InkWell(
                                onTap: () => widget.store
                                    .navigate(const AppRoute.home()),
                                child: const Text(
                                  'Home',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: KidsCampColors.textSecondary,
                                  ),
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 6),
                                child: Text(
                                  '/',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: KidsCampColors.textLight,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  isSearch
                                      ? 'Search Results'
                                      : _capitalize(widget.category),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: KidsCampColors.textPrimary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),

                          // Category switcher pills
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: catalog.categories.keys.map((catKey) {
                              final active =
                                  !isSearch && widget.category == catKey;
                              return InkWell(
                                borderRadius: BorderRadius.circular(20),
                                onTap: () => widget.store.navigate(
                                  AppRoute.category(catKey),
                                ),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: active
                                        ? KidsCampColors.pink
                                        : KidsCampColors.surfaceWhite,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: active
                                          ? KidsCampColors.pink
                                          : KidsCampColors.borderInput,
                                    ),
                                  ),
                                  child: Text(
                                    '${catKey.toUpperCase()} (5)',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.4,
                                      color: active
                                          ? Colors.white
                                          : KidsCampColors.textPrimary,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 16),

                          // Toolbar
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            alignment: WrapAlignment.spaceBetween,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: <Widget>[
                              Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: <Widget>[
                                  Text(
                                    title,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: KidsCampColors.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    ' - ${filteredProducts.length} ${filteredProducts.length == 1 ? 'item' : 'items'}',
                                    style: const TextStyle(
                                      fontSize: 15,
                                      color: Color(0xFF878B94),
                                    ),
                                  ),
                                ],
                              ),
                              Wrap(
                                spacing: 10,
                                runSpacing: 8,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: <Widget>[
                                  if (isMobile)
                                    OutlinedButton(
                                      onPressed: () => _openMobileFilterSheet(
                                        context,
                                        availableBrands,
                                      ),
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor:
                                            KidsCampColors.textPrimary,
                                        backgroundColor: Colors.white,
                                        side: const BorderSide(
                                          color: KidsCampColors.borderInput,
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 10,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(2),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: <Widget>[
                                          const Text(
                                            'Filters',
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          if (activeFilterCount > 0) ...<Widget>[
                                            const SizedBox(width: 6),
                                            Text(
                                              '($activeFilterCount)',
                                              style: const TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w700,
                                                color: KidsCampColors.pink,
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  Wrap(
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    spacing: 4,
                                    runSpacing: 4,
                                    children: <Widget>[
                                      const Text(
                                        'Sort by:',
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: KidsCampColors.textSecondary,
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          border: Border.all(
                                            color: KidsCampColors.borderInput,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(2),
                                        ),
                                        child: DropdownButtonHideUnderline(
                                          child:
                                              DropdownButton<ProductSortOption>(
                                            value: _sortBy,
                                            isDense: true,
                                            style: const TextStyle(
                                              fontSize: 12.5,
                                              fontWeight: FontWeight.w700,
                                              color: KidsCampColors.textPrimary,
                                            ),
                                            items: ProductSortOption.values
                                                .map((opt) {
                                              return DropdownMenuItem(
                                                value: opt,
                                                child: Text(opt.label),
                                              );
                                            }).toList(),
                                            onChanged: (val) {
                                              if (val != null) {
                                                setState(() => _sortBy = val);
                                              }
                                            },
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),

                          // Sidebar + Product Grid
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              if (!isMobile)
                                Container(
                                  width: sidebarWidth,
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      top: BorderSide(
                                          color: KidsCampColors.borderSoft),
                                      right: BorderSide(
                                          color: KidsCampColors.borderSoft),
                                    ),
                                  ),
                                  child: _FilterContent(
                                    availableBrands: availableBrands,
                                    selectedBrands: _selectedBrands,
                                    onToggleBrand: _toggleBrand,
                                    maxPrice: _maxPrice,
                                    onSelectMaxPrice: (p) =>
                                        setState(() => _maxPrice = p),
                                    onClearAll: _clearAll,
                                  ),
                                ),
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(
                                    left: isMobile
                                        ? 0
                                        : (w >= 960 ? 24 : 16),
                                    top: 18,
                                  ),
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      top: BorderSide(
                                          color: KidsCampColors.borderSoft),
                                    ),
                                  ),
                                  child: filteredProducts.isEmpty
                                      ? _EmptyResultsState(
                                          onViewMens: () {
                                            _clearAll();
                                            widget.store.navigate(
                                              const AppRoute.category('men'),
                                            );
                                          },
                                        )
                                      : GridView.builder(
                                          shrinkWrap: true,
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          gridDelegate:
                                              SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: gridCols,
                                            crossAxisSpacing:
                                                isMobile ? 12 : 18,
                                            mainAxisSpacing:
                                                isMobile ? 16 : 24,
                                            childAspectRatio:
                                                isMobile ? 0.45 : 0.49,
                                          ),
                                          itemCount: filteredProducts.length,
                                          itemBuilder: (_, idx) {
                                            final Product product =
                                                filteredProducts[idx];
                                            return ProductCard(
                                              product: product,
                                              isWishlisted: widget.store
                                                  .isWishlisted(product.id),
                                              onToggleWishlist: () =>
                                                  widget.store
                                                      .toggleWishlist(product),
                                              onTap: () => showProductModal(
                                                context,
                                                product: product,
                                                store: widget.store,
                                              ),
                                            );
                                          },
                                        ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            FooterSection(store: widget.store),
          ],
        );
      },
    );
  }

  String _capitalize(String s) {
    if (s.isEmpty) return s;
    return s[0].toUpperCase() + s.substring(1);
  }
}

class _FilterContent extends StatelessWidget {
  const _FilterContent({
    required this.availableBrands,
    required this.selectedBrands,
    required this.onToggleBrand,
    required this.maxPrice,
    required this.onSelectMaxPrice,
    required this.onClearAll,
  });

  final List<String> availableBrands;
  final Set<String> selectedBrands;
  final ValueChanged<String> onToggleBrand;
  final int? maxPrice;
  final ValueChanged<int?> onSelectMaxPrice;
  final VoidCallback onClearAll;

  static const List<({String label, int value})> _priceOptions =
      <({String label, int value})>[
    (label: 'Under Rs. 500', value: 500),
    (label: 'Under Rs. 1,000', value: 1000),
    (label: 'Under Rs. 2,000', value: 2000),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.fromLTRB(0, 16, 16, 12),
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: KidsCampColors.borderSoft),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              const Expanded(
                child: Text(
                  'FILTERS',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                    color: KidsCampColors.textPrimary,
                  ),
                ),
              ),
              if (selectedBrands.isNotEmpty || maxPrice != null)
                InkWell(
                  onTap: onClearAll,
                  child: const Text(
                    'CLEAR ALL',
                    style: TextStyle(
                      color: KidsCampColors.pink,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(0, 16, 16, 14),
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: KidsCampColors.borderSoft),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                'BRAND',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: KidsCampColors.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              ...availableBrands.map((brand) {
                final checked = selectedBrands.contains(brand);
                return InkWell(
                  onTap: () => onToggleBrand(brand),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: <Widget>[
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: Checkbox(
                            value: checked,
                            onChanged: (_) => onToggleBrand(brand),
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            brand,
                            style: const TextStyle(
                              fontSize: 13,
                              color: KidsCampColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(0, 16, 16, 14),
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: KidsCampColors.borderSoft),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                'PRICE',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: KidsCampColors.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              RadioGroup<int>(
                groupValue: maxPrice,
                onChanged: (val) => onSelectMaxPrice(val),
                child: Column(
                  children: _priceOptions.map((opt) {
                    return InkWell(
                      onTap: () => onSelectMaxPrice(opt.value),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: <Widget>[
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: Radio<int>(
                                value: opt.value,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                opt.label,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: KidsCampColors.textPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              if (maxPrice != null) ...<Widget>[
                const SizedBox(height: 6),
                InkWell(
                  onTap: () => onSelectMaxPrice(null),
                  child: const Text(
                    'Reset price',
                    style: TextStyle(
                      color: KidsCampColors.pink,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _EmptyResultsState extends StatelessWidget {
  const _EmptyResultsState({required this.onViewMens});

  final VoidCallback onViewMens;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 60),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Text(
              'No matching products found',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: KidsCampColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Try clearing your filters or searching another term.',
              textAlign: TextAlign.center,
              style: TextStyle(color: KidsCampColors.textSecondary),
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: onViewMens,
              style: KidsCampButtons.pink(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              ),
              child: const Text(
                "VIEW MEN'S COLLECTION",
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
