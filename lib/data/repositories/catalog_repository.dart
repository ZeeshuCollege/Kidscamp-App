import '../../domain/models/product.dart';
import '../catalog_data.dart';

enum ProductSortOption {
  recommended('Recommended'),
  discount('Better Discount'),
  priceAsc('Price: Low to High'),
  priceDesc('Price: High to Low'),
  rating('Customer Rating');

  const ProductSortOption(this.label);
  final String label;
}

class CatalogRepository {
  const CatalogRepository();

  List<Product> get allProducts => allCatalogProducts;

  Map<String, List<Product>> get byCategory => catalogByCategoryMap;

  Map<String, CategoryMeta> get categories => categoryMetaMap;

  CategoryMeta metaFor(String category) =>
      categoryMetaMap[category] ?? categoryMetaMap['men']!;

  Product? findById(String id) {
    for (final p in allCatalogProducts) {
      if (p.id == id) return p;
    }
    return null;
  }

  List<Product> search(String query, {int? limit}) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return const <Product>[];
    final matches = allCatalogProducts.where((p) {
      return p.brand.toLowerCase().contains(q) ||
          p.productName.toLowerCase().contains(q) ||
          p.articleCategory.toLowerCase().contains(q) ||
          p.categoryGroup.toLowerCase().contains(q);
    });
    if (limit != null) {
      return matches.take(limit).toList(growable: false);
    }
    return matches.toList(growable: false);
  }

  List<Product> productsFor({
    required String category,
    String searchQuery = '',
  }) {
    if (searchQuery.trim().isNotEmpty) {
      return search(searchQuery);
    }
    return catalogByCategoryMap[category] ?? catalogByCategoryMap['men']!;
  }

  List<Product> filterAndSort({
    required List<Product> base,
    required Set<String> selectedBrands,
    int? maxPrice,
    required ProductSortOption sortBy,
  }) {
    final list = base.where((p) {
      if (selectedBrands.isNotEmpty && !selectedBrands.contains(p.brand)) {
        return false;
      }
      if (maxPrice != null && p.price > maxPrice) {
        return false;
      }
      return true;
    }).toList();

    switch (sortBy) {
      case ProductSortOption.recommended:
        break;
      case ProductSortOption.priceAsc:
        list.sort((a, b) => a.price.compareTo(b.price));
      case ProductSortOption.priceDesc:
        list.sort((a, b) => b.price.compareTo(a.price));
      case ProductSortOption.rating:
        list.sort((a, b) => b.rating.compareTo(a.rating));
      case ProductSortOption.discount:
        list.sort((a, b) => b.discountRatio.compareTo(a.discountRatio));
    }
    return list;
  }
}
