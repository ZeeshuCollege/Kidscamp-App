import 'package:flutter/material.dart';
import '../../domain/models/product.dart';
import '../../state/kidscamp_store.dart';
import '../../theme/kidscamp_theme.dart';
import 'kc_network_image.dart';

String _formatThousands(int n) {
  final str = n.toString();
  final buf = StringBuffer();
  for (var i = 0; i < str.length; i++) {
    final posFromRight = str.length - i;
    if (i > 0 && posFromRight % 3 == 0) buf.write(',');
    buf.write(str[i]);
  }
  return buf.toString();
}

Future<void> showProductModal(
  BuildContext context, {
  required Product product,
  required KidsCampStore store,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    useSafeArea: true,
    builder: (ctx) => _ProductModalSheet(
      product: product,
      store: store,
    ),
  );
}

class _ProductModalSheet extends StatefulWidget {
  const _ProductModalSheet({
    required this.product,
    required this.store,
  });

  final Product product;
  final KidsCampStore store;

  @override
  State<_ProductModalSheet> createState() => _ProductModalSheetState();
}

class _ProductModalSheetState extends State<_ProductModalSheet> {
  late final PageController _pageController;
  int _activeImg = 0;
  String _selectedSize = '';
  bool _sizeError = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    if (widget.product.sizes.length == 1) {
      _selectedSize = widget.product.sizes.first;
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _handleAddToBag() {
    if (_selectedSize.isEmpty) {
      setState(() => _sizeError = true);
      return;
    }
    widget.store.addToBag(widget.product, _selectedSize);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final images = product.galleryImages;

    return ListenableBuilder(
      listenable: widget.store,
      builder: (context, _) {
        final wishlisted = widget.store.isWishlisted(product.id);
        return Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.92,
            maxWidth: 920,
          ),
          decoration: const BoxDecoration(
            color: KidsCampColors.surfaceWhite,
            borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              // Header
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: KidsCampColors.border),
                  ),
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        'KIDSCAMP › ${product.categoryGroup.toUpperCase()} › ${product.articleCategory.toUpperCase()}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: KidsCampColors.textSecondary,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close, size: 22),
                      color: KidsCampColors.textSecondary,
                      visualDensity: VisualDensity.compact,
                      tooltip: 'Close',
                    ),
                  ],
                ),
              ),
              Flexible(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final wide = constraints.maxWidth >= 680;
                    if (wide) {
                      return SingleChildScrollView(
                        padding: const EdgeInsets.all(24),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Expanded(
                              flex: 105,
                              child: _buildGallery(images, maxHeight: 420),
                            ),
                            const SizedBox(width: 28),
                            Expanded(
                              flex: 100,
                              child: _buildDetails(product, wishlisted),
                            ),
                          ],
                        ),
                      );
                    }
                    return SingleChildScrollView(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          _buildGallery(images, maxHeight: 360),
                          const SizedBox(height: 16),
                          _buildDetails(product, wishlisted),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGallery(List<String> images, {required double maxHeight}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Container(
          width: double.infinity,
          color: KidsCampColors.surfaceInput,
          alignment: Alignment.center,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight),
            child: AspectRatio(
              aspectRatio: 3 / 4,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: images.length,
                  onPageChanged: (idx) => setState(() => _activeImg = idx),
                  itemBuilder: (_, idx) => Center(
                    child: KcNetworkImage(
                      url: images[idx],
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (images.length > 1) ...<Widget>[
          const SizedBox(height: 10),
          Center(
            child: SizedBox(
              height: 74,
              child: ListView.separated(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: images.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (_, idx) {
                  final active = _activeImg == idx;
                  return GestureDetector(
                    onTap: () {
                      setState(() => _activeImg = idx);
                      _pageController.animateToPage(
                        idx,
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOut,
                      );
                    },
                    child: Container(
                      width: 56,
                      height: 74,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: active
                              ? KidsCampColors.pink
                              : KidsCampColors.border,
                          width: active ? 2 : 1,
                        ),
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(1),
                        child: KcNetworkImage(
                          url: images[idx],
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildDetails(Product product, bool wishlisted) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          product.brand,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: KidsCampColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          product.productName,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: KidsCampColors.textSecondary,
          ),
        ),
        const SizedBox(height: 14),
        if (product.rating > 0) ...<Widget>[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              border: Border.all(color: KidsCampColors.border),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  product.rating.toStringAsFixed(1),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: KidsCampColors.textPrimary,
                  ),
                ),
                const SizedBox(width: 5),
                const Text(
                  '★',
                  style: TextStyle(
                    fontSize: 14,
                    color: KidsCampColors.ratingTeal,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  child: Text(
                    '|',
                    style: TextStyle(color: KidsCampColors.borderInput),
                  ),
                ),
                Text(
                  '${_formatThousands(product.ratingCount)} Ratings',
                  style: const TextStyle(
                    fontSize: 14,
                    color: KidsCampColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
        ],
        Container(
          width: double.infinity,
          padding: const EdgeInsets.only(top: 14),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: KidsCampColors.border)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Wrap(
                spacing: 10,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  Text(
                    '₹${product.price}',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: KidsCampColors.textPrimary,
                    ),
                  ),
                  if (product.mrp > product.price)
                    Text(
                      'MRP ₹${product.mrp}',
                      style: const TextStyle(
                        fontSize: 16,
                        color: KidsCampColors.textMuted,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  if (product.discountDisplayLabel.isNotEmpty)
                    Text(
                      product.discountDisplayLabel,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: KidsCampColors.discountOrange,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              const Text(
                'inclusive of all taxes',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: KidsCampColors.successGreen,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'SELECT SIZE',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
            color: KidsCampColors.textPrimary,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: product.sizes.map((sz) {
            final selected = _selectedSize == sz;
            return InkWell(
              borderRadius: BorderRadius.circular(23),
              onTap: () {
                setState(() {
                  _selectedSize = sz;
                  _sizeError = false;
                });
              },
              child: Container(
                constraints: const BoxConstraints(minWidth: 46, minHeight: 46),
                padding: const EdgeInsets.symmetric(horizontal: 14),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(23),
                  border: Border.all(
                    color: selected
                        ? KidsCampColors.pink
                        : KidsCampColors.borderSize,
                    width: selected ? 1.5 : 1,
                  ),
                ),
                child: Text(
                  sz,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: selected
                        ? KidsCampColors.pink
                        : KidsCampColors.textPrimary,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        if (_sizeError) ...<Widget>[
          const SizedBox(height: 8),
          const Text(
            'Please select a size',
            style: TextStyle(
              color: KidsCampColors.pink,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
        const SizedBox(height: 20),
        Row(
          children: <Widget>[
            Expanded(
              flex: 14,
              child: ElevatedButton(
                onPressed: _handleAddToBag,
                style: KidsCampButtons.pink(),
                child: const Text(
                  'ADD TO BAG',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 12,
              child: OutlinedButton(
                onPressed: () => widget.store.toggleWishlist(product),
                style: KidsCampButtons.outline(),
                child: Text(
                  wishlisted ? '♥ WISHLISTED' : '♡ WISHLIST',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.only(top: 14),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: KidsCampColors.border)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                '100% Original Products · Sold on KidsCamp',
                style: TextStyle(
                  fontSize: 13,
                  color: KidsCampColors.textSecondary,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Pay on delivery might be available',
                style: TextStyle(
                  fontSize: 13,
                  color: KidsCampColors.textSecondary,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Easy 14 days returns and exchanges',
                style: TextStyle(
                  fontSize: 13,
                  color: KidsCampColors.textSecondary,
                ),
              ),
              if (product.primaryColour.isNotEmpty) ...<Widget>[
                const SizedBox(height: 6),
                Text(
                  'Primary Colour: ${product.primaryColour}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: KidsCampColors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
