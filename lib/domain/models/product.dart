class CategoryMeta {
  const CategoryMeta({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;
}

class Product {
  const Product({
    required this.id,
    required this.categoryGroup,
    required this.articleCategory,
    required this.brand,
    required this.productName,
    required this.primaryColour,
    required this.price,
    required this.mrp,
    required this.discountDisplayLabel,
    required this.rating,
    required this.ratingCount,
    required this.sizes,
    required this.searchImage,
    required this.images,
  });

  final String id;
  final String categoryGroup;
  final String articleCategory;
  final String brand;
  final String productName;
  final String primaryColour;
  final int price;
  final int mrp;
  final String discountDisplayLabel;
  final double rating;
  final int ratingCount;
  final List<String> sizes;
  final String searchImage;
  final List<String> images;

  List<String> get galleryImages =>
      images.isNotEmpty ? images : <String>[searchImage];

  double get discountRatio => mrp > 0 ? (mrp - price) / mrp : 0.0;
}

class BagItem {
  const BagItem({
    required this.product,
    required this.size,
    required this.qty,
  });

  final Product product;
  final String size;
  final int qty;

  BagItem copyWith({int? qty}) => BagItem(
        product: product,
        size: size,
        qty: qty ?? this.qty,
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': product.id,
        'size': size,
        'qty': qty,
      };
}
