import 'package:flutter/material.dart';
import '../../domain/models/product.dart';
import '../../state/kidscamp_store.dart';
import '../../theme/kidscamp_theme.dart';
import 'kc_network_image.dart';
import 'product_modal.dart';

Future<void> showWishlistDrawer(
  BuildContext context, {
  required KidsCampStore store,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close Wishlist',
    barrierColor: Colors.black.withValues(alpha: 0.45),
    transitionDuration: const Duration(milliseconds: 240),
    pageBuilder: (ctx, _, _) => Align(
      alignment: Alignment.centerRight,
      child: _WishlistDrawerPanel(store: store),
    ),
    transitionBuilder: (ctx, anim, _, child) {
      final offset = Tween<Offset>(
        begin: const Offset(1, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic));
      return SlideTransition(position: offset, child: child);
    },
  );
}

class _WishlistDrawerPanel extends StatelessWidget {
  const _WishlistDrawerPanel({required this.store});

  final KidsCampStore store;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final drawerWidth = screenWidth < 440 ? screenWidth * 0.92 : 440.0;

    return Material(
      color: KidsCampColors.surfaceWhite,
      elevation: 16,
      child: SafeArea(
        child: SizedBox(
          width: drawerWidth,
          height: double.infinity,
          child: ListenableBuilder(
            listenable: store,
            builder: (context, _) {
              final items = store.wishlistProducts;
              return Column(
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: KidsCampColors.border),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Expanded(
                          child: Text.rich(
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            TextSpan(
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: KidsCampColors.textPrimary,
                              ),
                              children: <TextSpan>[
                                const TextSpan(text: 'My Wishlist '),
                                TextSpan(
                                  text: '(${items.length} items)',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w400,
                                    color: KidsCampColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(Icons.close, size: 22),
                          color: KidsCampColors.textSecondary,
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: items.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 48,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: const <Widget>[
                                  Text(
                                    'YOUR WISHLIST IS EMPTY',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: KidsCampColors.textPrimary,
                                    ),
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    'Save items you love from KidsCamp categories to view them here anytime.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: KidsCampColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.all(18),
                            itemCount: items.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 14),
                            itemBuilder: (context, idx) {
                              final Product item = items[idx];
                              return Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  border:
                                      Border.all(color: KidsCampColors.border),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.of(context).pop();
                                        showProductModal(
                                          context,
                                          product: item,
                                          store: store,
                                        );
                                      },
                                      child: SizedBox(
                                        width: 72,
                                        height: 96,
                                        child: KcNetworkImage(
                                          url: item.searchImage,
                                          fit: BoxFit.cover,
                                          alignment: Alignment.topCenter,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: <Widget>[
                                              Expanded(
                                                child: Text(
                                                  item.brand,
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w700,
                                                    color: KidsCampColors
                                                        .textPrimary,
                                                  ),
                                                ),
                                              ),
                                              InkWell(
                                                onTap: () =>
                                                    store.toggleWishlist(item),
                                                child: const Padding(
                                                  padding: EdgeInsets.all(2),
                                                  child: Icon(
                                                    Icons.close,
                                                    size: 16,
                                                    color: KidsCampColors
                                                        .textLight,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            item.productName,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color:
                                                  KidsCampColors.textSecondary,
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Wrap(
                                            spacing: 6,
                                            crossAxisAlignment:
                                                WrapCrossAlignment.center,
                                            children: <Widget>[
                                              Text(
                                                'Rs. ${item.price}',
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w700,
                                                  color: KidsCampColors
                                                      .textPrimary,
                                                ),
                                              ),
                                              if (item.mrp > item.price)
                                                Text(
                                                  'Rs. ${item.mrp}',
                                                  style: const TextStyle(
                                                    fontSize: 11,
                                                    color: KidsCampColors
                                                        .textLight,
                                                    decoration: TextDecoration
                                                        .lineThrough,
                                                  ),
                                                ),
                                            ],
                                          ),
                                          const SizedBox(height: 8),
                                          SizedBox(
                                            width: double.infinity,
                                            child: OutlinedButton(
                                              onPressed: () =>
                                                  store.moveWishlistItemToBag(
                                                      item),
                                              style: OutlinedButton.styleFrom(
                                                foregroundColor:
                                                    KidsCampColors.pink,
                                                side: const BorderSide(
                                                  color: KidsCampColors.pink,
                                                ),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  vertical: 8,
                                                ),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(2),
                                                ),
                                              ),
                                              child: const Text(
                                                'MOVE TO BAG',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
