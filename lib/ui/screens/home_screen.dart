import 'dart:async';
import 'package:flutter/material.dart';
import '../../data/homepage_data.dart';
import '../../domain/models/homepage_node.dart';
import '../../state/kidscamp_store.dart';
import '../../theme/kidscamp_theme.dart';
import '../widgets/footer_section.dart';
import '../widgets/kc_network_image.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.store});

  final KidsCampStore store;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1600),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: homepageSections.map((section) {
                return switch (section) {
                  HomepageCarousel c => _OmgDealsCarousel(
                      carousel: c,
                      onSelectCategory: (cat) =>
                          store.navigate(AppRoute.category(cat)),
                    ),
                  HomepageContainer cont => _ContainerRow(
                      node: cont,
                      onSelectCategory: (cat) =>
                          store.navigate(AppRoute.category(cat)),
                    ),
                  HomepageBanner b => _BannerTile(
                      banner: b,
                      onTap: () =>
                          store.navigate(AppRoute.category(b.targetCategory)),
                    ),
                };
              }).toList(),
            ),
          ),
        ),
        FooterSection(store: store),
      ],
    );
  }
}

int _colsForWidth(int count, double width) {
  if (count <= 1) return 1;
  if (width >= 1024) return count;
  if (width >= 640) {
    if (count == 2) return 2;
    return 3;
  }
  if (count == 2) return 2;
  if (count == 3) return 3;
  return 2;
}

double _horizontalPadForWidth(double desktopPad, double width) {
  if (width >= 1024) return desktopPad;
  if (width >= 640) return desktopPad == 30 ? 16 : 20;
  return desktopPad == 30 ? 8 : 10;
}

class _ContainerRow extends StatelessWidget {
  const _ContainerRow({
    required this.node,
    required this.onSelectCategory,
  });

  final HomepageContainer node;
  final ValueChanged<String> onSelectCategory;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final count = node.children.length;
        final cols = _colsForWidth(count, width);
        final padL = _horizontalPadForWidth(node.paddingLeft, width);
        final padR = _horizontalPadForWidth(node.paddingRight, width);

        final rows = <Widget>[];
        for (var i = 0; i < node.children.length; i += cols) {
          final slice = node.children.sublist(
            i,
            (i + cols).clamp(0, node.children.length),
          );
          rows.add(
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                ...slice.map((child) {
                  return Expanded(
                    child: switch (child) {
                      HomepageBanner b => _BannerTile(
                          banner: b,
                          onTap: () => onSelectCategory(b.targetCategory),
                        ),
                      HomepageContainer c => _ContainerRow(
                          node: c,
                          onSelectCategory: onSelectCategory,
                        ),
                      HomepageCarousel car => _OmgDealsCarousel(
                          carousel: car,
                          onSelectCategory: onSelectCategory,
                        ),
                    },
                  );
                }),
                for (var pad = slice.length; pad < cols; pad++)
                  const Expanded(child: SizedBox.shrink()),
              ],
            ),
          );
        }

        return Padding(
          padding: EdgeInsets.fromLTRB(
            padL,
            node.paddingTop,
            padR,
            node.paddingBottom,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: rows,
          ),
        );
      },
    );
  }
}

class _BannerTile extends StatelessWidget {
  const _BannerTile({required this.banner, required this.onTap});

  final HomepageBanner banner;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: banner.aspectRatio,
        child: KcNetworkImage(
          url: banner.src,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class _OmgDealsCarousel extends StatefulWidget {
  const _OmgDealsCarousel({
    required this.carousel,
    required this.onSelectCategory,
  });

  final HomepageCarousel carousel;
  final ValueChanged<String> onSelectCategory;

  @override
  State<_OmgDealsCarousel> createState() => _OmgDealsCarouselState();
}

class _OmgDealsCarouselState extends State<_OmgDealsCarousel> {
  late final PageController _pageController;
  Timer? _timer;
  int _activeSlide = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    if (widget.carousel.slides.length > 1) {
      _timer = Timer.periodic(const Duration(milliseconds: 5500), (_) {
        if (!mounted || !_pageController.hasClients) return;
        final next = (_activeSlide + 1) % widget.carousel.slides.length;
        _pageController.animateToPage(
          next,
          duration: const Duration(milliseconds: 550),
          curve: Curves.easeOutCubic,
        );
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  double _estimateSlideHeight(HomepageContainer slide, double width) {
    final count = slide.children.length;
    if (count == 0) return 180;
    final cols = _colsForWidth(count, width);
    final padL = _horizontalPadForWidth(slide.paddingLeft, width);
    final padR = _horizontalPadForWidth(slide.paddingRight, width);
    final innerW = (width - padL - padR).clamp(1.0, double.infinity);
    final tileW = innerW / cols;
    final rows = (count / cols).ceil();
    final firstChild = slide.children.first;
    final ratio = firstChild is HomepageBanner ? firstChild.aspectRatio : 0.76;
    return slide.paddingTop +
        slide.paddingBottom +
        (tileW / ratio) * rows;
  }

  void _goTo(int index) {
    if (!_pageController.hasClients) return;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final slides = widget.carousel.slides;
    if (slides.isEmpty) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final slideHeight = _estimateSlideHeight(slides[_activeSlide], width);
        final isMobile = width < 640;

        return Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 24),
          child: Column(
            children: <Widget>[
              SizedBox(
                height: slideHeight,
                child: Stack(
                  children: <Widget>[
                    PageView.builder(
                      controller: _pageController,
                      itemCount: slides.length,
                      onPageChanged: (idx) => setState(() => _activeSlide = idx),
                      itemBuilder: (_, idx) => _ContainerRow(
                        node: slides[idx],
                        onSelectCategory: widget.onSelectCategory,
                      ),
                    ),
                    Positioned(
                      left: isMobile ? 6 : 14,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: _CarouselArrowButton(
                          icon: Icons.chevron_left,
                          size: isMobile ? 30 : 40,
                          onTap: () => _goTo(
                            (_activeSlide - 1 + slides.length) % slides.length,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: isMobile ? 6 : 14,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: _CarouselArrowButton(
                          icon: Icons.chevron_right,
                          size: isMobile ? 30 : 40,
                          onTap: () =>
                              _goTo((_activeSlide + 1) % slides.length),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List<Widget>.generate(slides.length, (idx) {
                  final active = _activeSlide == idx;
                  return GestureDetector(
                    onTap: () => _goTo(idx),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: active ? 22 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: active
                            ? KidsCampColors.textSecondary
                            : KidsCampColors.borderInput,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CarouselArrowButton extends StatelessWidget {
  const _CarouselArrowButton({
    required this.icon,
    required this.size,
    required this.onTap,
  });

  final IconData icon;
  final double size;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.92),
      shape: const CircleBorder(
        side: BorderSide(color: KidsCampColors.border),
      ),
      elevation: 3,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: size,
          height: size,
          child: Icon(
            icon,
            size: size * 0.6,
            color: KidsCampColors.couponDark,
          ),
        ),
      ),
    );
  }
}
