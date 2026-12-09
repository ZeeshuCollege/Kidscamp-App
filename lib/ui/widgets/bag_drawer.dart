import 'package:flutter/material.dart';
import '../../domain/models/product.dart';
import '../../state/kidscamp_store.dart';
import '../../theme/kidscamp_theme.dart';
import 'dashed_border_box.dart';
import 'kc_network_image.dart';

Future<void> showBagDrawer(
  BuildContext context, {
  required KidsCampStore store,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close Bag',
    barrierColor: Colors.black.withValues(alpha: 0.45),
    transitionDuration: const Duration(milliseconds: 240),
    pageBuilder: (ctx, _, _) => Align(
      alignment: Alignment.centerRight,
      child: _BagDrawerPanel(store: store),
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

class _BagDrawerPanel extends StatelessWidget {
  const _BagDrawerPanel({required this.store});

  final KidsCampStore store;

  void _close(BuildContext context) {
    store.resetOrderConfirmed();
    Navigator.of(context).pop();
  }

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
              final items = store.bagItems;
              final orderConfirmed = store.orderConfirmed;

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
                                const TextSpan(text: 'Shopping Bag '),
                                TextSpan(
                                  text: '(${store.bagCount} items)',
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
                          onPressed: () => _close(context),
                          icon: const Icon(Icons.close, size: 22),
                          color: KidsCampColors.textSecondary,
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: orderConfirmed
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 48,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  const Text(
                                    '✓',
                                    style: TextStyle(
                                      fontSize: 38,
                                      color: KidsCampColors.successGreen,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  const Text(
                                    'Order Confirmed!',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: KidsCampColors.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  const Text(
                                    'Thank you for shopping with KidsCamp. Your items will be delivered soon.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: KidsCampColors.textSecondary,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  ElevatedButton(
                                    onPressed: () => _close(context),
                                    style: KidsCampButtons.pink(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 14,
                                      ),
                                    ),
                                    child: const Text(
                                      'CONTINUE SHOPPING',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : items.isEmpty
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
                                        'Hey, it feels so light!',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                          color: KidsCampColors.textPrimary,
                                        ),
                                      ),
                                      SizedBox(height: 6),
                                      Text(
                                        "There is nothing in your KidsCamp bag. Let's add some items.",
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
                            : ListView(
                                padding: const EdgeInsets.all(18),
                                children: <Widget>[
                                  ...items.map((item) => Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 14),
                                        child: _BagItemCard(
                                          item: item,
                                          store: store,
                                        ),
                                      )),
                                  _CouponApplyBox(store: store),
                                ],
                              ),
                  ),
                  if (items.isNotEmpty && !orderConfirmed)
                    _BagPriceFooter(store: store),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _BagItemCard extends StatelessWidget {
  const _BagItemCard({required this.item, required this.store});

  final BagItem item;
  final KidsCampStore store;

  @override
  Widget build(BuildContext context) {
    final p = item.product;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: KidsCampColors.border),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 76,
            height: 100,
            child: KcNetworkImage(
              url: p.searchImage,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        p.brand,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: KidsCampColors.textPrimary,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () => store.removeFromBag(p.id, item.size),
                      child: const Padding(
                        padding: EdgeInsets.all(2),
                        child: Icon(
                          Icons.close,
                          size: 16,
                          color: KidsCampColors.textLight,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  p.productName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: KidsCampColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      color: KidsCampColors.surfaceInput,
                      child: Text(
                        'Size: ${item.size}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: KidsCampColors.textPrimary,
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: KidsCampColors.borderInput),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          InkWell(
                            onTap: () =>
                                store.updateBagQty(p.id, item.size, -1),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 3,
                              ),
                              child: Text(
                                '-',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              '${item.qty}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () => store.updateBagQty(p.id, item.size, 1),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 3,
                              ),
                              child: Text(
                                '+',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    Text(
                      '₹${p.price * item.qty}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: KidsCampColors.textPrimary,
                      ),
                    ),
                    if (p.mrp > p.price)
                      Text(
                        '₹${p.mrp * item.qty}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: KidsCampColors.textLight,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CouponApplyBox extends StatelessWidget {
  const _CouponApplyBox({required this.store});

  final KidsCampStore store;

  @override
  Widget build(BuildContext context) {
    final eligible = store.totalSale >= 1999;
    final applied = store.couponApplied;
    return DashedBorderBox(
      padding: const EdgeInsets.all(12),
      color: KidsCampColors.borderInput,
      borderRadius: 2,
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text(
                  'KIDSCAMP500',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: KidsCampColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  eligible
                      ? 'Save ₹500 on this order'
                      : 'Add ₹${1999 - store.totalSale} more to unlock ₹500 OFF',
                  style: const TextStyle(
                    fontSize: 11,
                    color: KidsCampColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Opacity(
            opacity: eligible ? 1 : 0.5,
            child: OutlinedButton(
              onPressed: eligible ? store.toggleCoupon : null,
              style: OutlinedButton.styleFrom(
                backgroundColor:
                    applied ? KidsCampColors.pink : KidsCampColors.surfaceWhite,
                foregroundColor:
                    applied ? Colors.white : KidsCampColors.pink,
                side: const BorderSide(color: KidsCampColors.pink),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                minimumSize: Size.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              child: Text(
                applied ? 'APPLIED' : 'APPLY',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BagPriceFooter extends StatelessWidget {
  const _BagPriceFooter({required this.store});

  final KidsCampStore store;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: const BoxDecoration(
        color: KidsCampColors.surfaceFooter,
        border: Border(top: BorderSide(color: KidsCampColors.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            'PRICE DETAILS (${store.bagCount} Items)',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: KidsCampColors.textSecondary,
            ),
          ),
          const SizedBox(height: 10),
          _priceRow('Total MRP', '₹${store.totalMrp}'),
          const SizedBox(height: 6),
          _priceRow(
            'Discount on MRP',
            '-₹${store.discountOnMrp}',
            valueColor: KidsCampColors.successGreen,
            labelColor: KidsCampColors.successGreen,
          ),
          if (store.couponDiscount > 0) ...<Widget>[
            const SizedBox(height: 6),
            _priceRow(
              'Coupon Discount (KIDSCAMP500)',
              '-₹${store.couponDiscount}',
              valueColor: KidsCampColors.successGreen,
              labelColor: KidsCampColors.successGreen,
            ),
          ],
          const SizedBox(height: 6),
          _priceRow(
            'Platform Fee',
            'FREE',
            valueColor: KidsCampColors.successGreen,
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.only(top: 8),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: KidsCampColors.border)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                const Text(
                  'Total Amount',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: KidsCampColors.textPrimary,
                  ),
                ),
                Text(
                  '₹${store.finalAmount}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: KidsCampColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: store.placeOrder,
            style: KidsCampButtons.pink(),
            child: const Text(
              'PLACE ORDER',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _priceRow(
    String label,
    String value, {
    Color labelColor = KidsCampColors.textPrimary,
    Color valueColor = KidsCampColors.textPrimary,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 13, color: labelColor),
          ),
        ),
        const SizedBox(width: 8),
        Text(value, style: TextStyle(fontSize: 13, color: valueColor)),
      ],
    );
  }
}
