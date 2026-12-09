import 'package:flutter/material.dart';
import '../../domain/models/product.dart';
import '../../theme/kidscamp_theme.dart';
import 'kc_network_image.dart';

String formatRatingCount(int count) {
  if (count <= 0) return '0';
  if (count >= 1000) {
    final v = count / 1000.0;
    final formatted = v.toStringAsFixed(1);
    return '${formatted.endsWith('.0') ? formatted.substring(0, formatted.length - 2) : formatted}k';
  }
  return count.toString();
}

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.isWishlisted,
    required this.onToggleWishlist,
    required this.onTap,
  });

  final Product product;
  final bool isWishlisted;
  final VoidCallback onToggleWishlist;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: KidsCampColors.surfaceWhite,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            AspectRatio(
              aspectRatio: 3 / 4,
              child: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  KcNetworkImage(
                    url: product.searchImage,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                  if (product.rating > 0)
                    Positioned(
                      left: 8,
                      bottom: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(2),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Text(
                              product.rating.toStringAsFixed(1),
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: KidsCampColors.textPrimary,
                              ),
                            ),
                            const SizedBox(width: 3),
                            const Text(
                              '★',
                              style: TextStyle(
                                fontSize: 11,
                                color: KidsCampColors.ratingTeal,
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 4),
                              child: Text(
                                '|',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: KidsCampColors.textLight,
                                ),
                              ),
                            ),
                            Text(
                              formatRatingCount(product.ratingCount),
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: KidsCampColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Material(
                      color: Colors.white.withValues(alpha: 0.9),
                      shape: const CircleBorder(),
                      elevation: 1,
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: onToggleWishlist,
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: Icon(
                            isWishlisted ? Icons.favorite : Icons.favorite_border,
                            size: 18,
                            color: isWishlisted
                                ? KidsCampColors.pink
                                : KidsCampColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 10, 8, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    product.brand,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: KidsCampColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    product.productName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w400,
                      color: KidsCampColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 5,
                    runSpacing: 2,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: <Widget>[
                      Text(
                        'Rs. ${product.price}',
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: KidsCampColors.textPrimary,
                        ),
                      ),
                      if (product.mrp > product.price)
                        Text(
                          'Rs. ${product.mrp}',
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: KidsCampColors.textMuted,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      if (product.discountDisplayLabel.isNotEmpty)
                        Text(
                          product.discountDisplayLabel,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: KidsCampColors.discountOrange,
                          ),
                        ),
                    ],
                  ),
                  if (product.sizes.isNotEmpty) ...<Widget>[
                    const SizedBox(height: 4),
                    Text(
                      'Sizes: ${product.sizes.take(5).join(', ')}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        color: KidsCampColors.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
