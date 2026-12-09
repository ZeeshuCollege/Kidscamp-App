import 'package:flutter/material.dart';
import '../../domain/models/product.dart';
import '../../state/kidscamp_store.dart';
import '../../theme/kidscamp_theme.dart';
import '../widgets/footer_section.dart';
import '../widgets/kidscamp_logo.dart';
import '../widgets/product_card.dart';
import '../widgets/product_modal.dart';

class StudioScreen extends StatelessWidget {
  const StudioScreen({super.key, required this.store});

  final KidsCampStore store;

  @override
  Widget build(BuildContext context) {
    final catalog = store.catalog;

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        return ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1280),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final w = constraints.maxWidth;
                    final isMobile = w < 768;
                    final cols = w >= 1100
                        ? 5
                        : w >= 860
                            ? 4
                            : w >= 640
                                ? 3
                                : 2;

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
                          Container(
                            padding: const EdgeInsets.only(bottom: 16),
                            margin: const EdgeInsets.only(bottom: 24),
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom:
                                    BorderSide(color: KidsCampColors.border),
                              ),
                            ),
                            child: Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              alignment: WrapAlignment.spaceBetween,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: <Widget>[
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    const StudioWordmark(fontSize: 22),
                                    const SizedBox(width: 14),
                                    Flexible(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: const <Widget>[
                                          Text(
                                            'KidsCamp Studio Lookbook',
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w700,
                                              color: KidsCampColors.textPrimary,
                                            ),
                                          ),
                                          Text(
                                            'Curated 5-piece edits across every KidsCamp category',
                                            style: TextStyle(
                                              fontSize: 13,
                                              color:
                                                  KidsCampColors.textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                OutlinedButton(
                                  onPressed: () =>
                                      store.navigate(const AppRoute.home()),
                                  style: KidsCampButtons.outline(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 10,
                                    ),
                                  ),
                                  child: const Text(
                                    'BACK TO HOME',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ...catalog.byCategory.entries.map((entry) {
                            final catKey = entry.key;
                            final items = entry.value;
                            final meta = catalog.metaFor(catKey);
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 36),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: <Widget>[
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            Text(
                                              meta.title,
                                              style: const TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w700,
                                                color:
                                                    KidsCampColors.textPrimary,
                                              ),
                                            ),
                                            Text(
                                              '${meta.subtitle} · 5 curated items',
                                              style: const TextStyle(
                                                fontSize: 13,
                                                color: KidsCampColors.textMuted,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      InkWell(
                                        onTap: () => store.navigate(
                                          AppRoute.category(catKey),
                                        ),
                                        child: const Padding(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 4,
                                            horizontal: 4,
                                          ),
                                          child: Text(
                                            'VIEW ALL 5 ›',
                                            style: TextStyle(
                                              color: KidsCampColors.pink,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 13,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 14),
                                  GridView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: cols,
                                      crossAxisSpacing: isMobile ? 12 : 18,
                                      mainAxisSpacing: isMobile ? 16 : 24,
                                      childAspectRatio: isMobile ? 0.45 : 0.49,
                                    ),
                                    itemCount: items.length,
                                    itemBuilder: (_, idx) {
                                      final Product prod = items[idx];
                                      return ProductCard(
                                        product: prod,
                                        isWishlisted:
                                            store.isWishlisted(prod.id),
                                        onToggleWishlist: () =>
                                            store.toggleWishlist(prod),
                                        onTap: () => showProductModal(
                                          context,
                                          product: prod,
                                          store: store,
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            FooterSection(store: store),
          ],
        );
      },
    );
  }
}
