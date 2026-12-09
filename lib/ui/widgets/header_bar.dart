import 'package:flutter/material.dart';
import '../../data/navigation_data.dart';
import '../../domain/models/navigation_item.dart';
import '../../domain/models/product.dart';
import '../../state/kidscamp_store.dart';
import '../../theme/kidscamp_theme.dart';
import 'bag_drawer.dart';
import 'kc_network_image.dart';
import 'kidscamp_logo.dart';
import 'mandatory_update_dialog.dart';
import 'product_modal.dart';
import 'wishlist_drawer.dart';

class HeaderBar extends StatefulWidget {
  const HeaderBar({
    super.key,
    required this.store,
    required this.onOpenMenu,
  });

  final KidsCampStore store;
  final VoidCallback onOpenMenu;

  @override
  State<HeaderBar> createState() => _HeaderBarState();
}

class _HeaderBarState extends State<HeaderBar> {
  final TextEditingController _searchCtrl = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  bool _mobileSearchOpen = false;
  bool _showSuggestions = false;

  @override
  void initState() {
    super.initState();
    _syncQueryFromRoute();
    widget.store.addListener(_onStoreChanged);
    _searchFocus.addListener(() {
      if (!_searchFocus.hasFocus && mounted) {
        Future<void>.delayed(const Duration(milliseconds: 120), () {
          if (mounted && !_searchFocus.hasFocus) {
            setState(() => _showSuggestions = false);
          }
        });
      }
    });
  }

  void _onStoreChanged() {
    _syncQueryFromRoute();
  }

  void _syncQueryFromRoute() {
    final route = widget.store.route;
    final target = route.view == AppView.search ? route.query : '';
    if (_searchCtrl.text != target && !_searchFocus.hasFocus) {
      _searchCtrl.text = target;
    }
  }

  @override
  void dispose() {
    widget.store.removeListener(_onStoreChanged);
    _searchCtrl.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  List<Product> get _suggestions {
    final q = _searchCtrl.text.trim();
    if (q.isEmpty) return const <Product>[];
    return widget.store.catalog.search(q, limit: 6);
  }

  void _submitSearch() {
    final q = _searchCtrl.text.trim();
    setState(() {
      _showSuggestions = false;
      _mobileSearchOpen = false;
    });
    _searchFocus.unfocus();
    if (q.isNotEmpty) {
      widget.store.navigate(AppRoute.search(q));
    }
  }

  void _selectSuggestion(Product prod) {
    setState(() {
      _showSuggestions = false;
      _mobileSearchOpen = false;
    });
    _searchFocus.unfocus();
    showProductModal(context, product: prod, store: widget.store);
  }

  void _showDesktopMegaMenu(BuildContext context, NavItem item) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.3),
      builder: (ctx) => Dialog(
        insetPadding: const EdgeInsets.fromLTRB(16, 76, 16, 24),
        alignment: Alignment.topCenter,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        child: item.group == 'studio'
            ? SizedBox(
                width: 545,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      const StudioWordmark(fontSize: 22),
                      const SizedBox(height: 8),
                      const Text(
                        'Your daily inspiration for everything fashion on KidsCamp',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: KidsCampColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const SizedBox(
                        height: 220,
                        width: double.infinity,
                        child: KcNetworkImage(
                          url:
                              'https://constant.myntassets.com/web/assets/img/sudio-nav-banner.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 18),
                      OutlinedButton(
                        onPressed: () {
                          Navigator.of(ctx).pop();
                          widget.store.navigateToGroup('studio');
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: KidsCampColors.textPrimary,
                          side: const BorderSide(
                              color: KidsCampColors.borderInput),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                        ),
                        child: const Text(
                          'EXPLORE STUDIO ›',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: item.columns.asMap().entries.map((entry) {
                      final colIdx = entry.key;
                      final col = entry.value;
                      return Expanded(
                        child: Container(
                          color: colIdx.isOdd
                              ? KidsCampColors.surfaceInput
                                  .withValues(alpha: 0.45)
                              : Colors.transparent,
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: col.asMap().entries.map((secEntry) {
                              final sec = secEntry.value;
                              return Padding(
                                padding: EdgeInsets.only(
                                  top: secEntry.key > 0 ? 10 : 0,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    if (secEntry.key > 0)
                                      const Divider(
                                        color: KidsCampColors.border,
                                        height: 12,
                                      ),
                                    if (sec.title != null)
                                      InkWell(
                                        onTap: () {
                                          Navigator.of(ctx).pop();
                                          widget.store
                                              .navigateToGroup(item.group);
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 4),
                                          child: Text(
                                            sec.title!,
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w700,
                                              color: item.color,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ...sec.links.map((lnk) => InkWell(
                                          onTap: () {
                                            Navigator.of(ctx).pop();
                                            widget.store
                                                .navigateToGroup(item.group);
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 2.5),
                                            child: Text(
                                              lnk.label,
                                              style: const TextStyle(
                                                fontSize: 13,
                                                color:
                                                    KidsCampColors.textPrimary,
                                              ),
                                            ),
                                          ),
                                        )),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
      ),
    );
  }

  void _showProfileMenu(BuildContext context) {
    final user = widget.store.currentUser;
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        alignment: Alignment.topRight,
        insetPadding: const EdgeInsets.fromLTRB(16, 76, 20, 16),
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        child: SizedBox(
          width: 260,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  user != null ? 'Hello ${user.name}' : 'Welcome',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: KidsCampColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  user != null
                      ? user.displayIdentifier
                      : 'To access account and manage orders on KidsCamp',
                  style: const TextStyle(
                    fontSize: 12,
                    color: KidsCampColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                if (user == null)
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.of(ctx).pop();
                            widget.store.navigate(const AppRoute.login());
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: KidsCampColors.pink,
                            side: const BorderSide(color: KidsCampColors.pink),
                            backgroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                          ),
                          child: const Text(
                            'LOGIN',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.of(ctx).pop();
                            widget.store.navigate(const AppRoute.signup());
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: KidsCampColors.pinkCta,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                          ),
                          child: const Text(
                            'SIGN UP',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                else
                  OutlinedButton(
                    onPressed: () {
                      Navigator.of(ctx).pop();
                      widget.store.logout();
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: KidsCampColors.pink,
                      side: const BorderSide(color: KidsCampColors.border),
                      backgroundColor: Colors.white,
                    ),
                    child: const Text(
                      'LOGOUT',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5,
                      ),
                    ),
                  ),
                const Divider(color: KidsCampColors.border, height: 22),
                _profileLink('Orders', () {
                  Navigator.of(ctx).pop();
                  showBagDrawer(context, store: widget.store);
                }),
                _profileLink('Wishlist (${widget.store.wishlistCount})', () {
                  Navigator.of(ctx).pop();
                  showWishlistDrawer(context, store: widget.store);
                }),
                _profileLink('KidsCamp Insider', () {
                  Navigator.of(ctx).pop();
                  widget.store.navigateToGroup('kids');
                }),
                _profileLink('Gift Cards', () {
                  Navigator.of(ctx).pop();
                  widget.store.navigate(const AppRoute.home());
                }),
                const Divider(color: KidsCampColors.border, height: 18),
                _profileLink(
                  'Check for Updates (v${widget.store.currentVersion}+${widget.store.currentBuildNumber})',
                  () {
                    Navigator.of(ctx).pop();
                    showUpdateServerConfigDialog(context, store: widget.store);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _profileLink(String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: KidsCampColors.couponDark,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isDesktopNav = screenWidth >= 1024;
    final isTabletOrDesktopSearch = screenWidth >= 768;

    return ListenableBuilder(
      listenable: widget.store,
      builder: (context, _) {
        final route = widget.store.route;
        final suggestions = _showSuggestions ? _suggestions : const <Product>[];

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              height: isDesktopNav ? 72 : 60,
              padding: EdgeInsets.symmetric(horizontal: isDesktopNav ? 24 : 12),
              decoration: BoxDecoration(
                color: KidsCampColors.surfaceWhite,
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: <Widget>[
                  if (!isDesktopNav) ...<Widget>[
                    IconButton(
                      onPressed: widget.onOpenMenu,
                      icon: const Icon(Icons.menu, size: 24),
                      color: KidsCampColors.textPrimary,
                      tooltip: 'Open menu',
                      visualDensity: VisualDensity.compact,
                    ),
                    const SizedBox(width: 4),
                  ],
                  InkWell(
                    onTap: () {
                      setState(() => _mobileSearchOpen = false);
                      widget.store.navigate(const AppRoute.home());
                    },
                    child: KidsCampWordmark(
                      fontSize: isTabletOrDesktopSearch ? 19 : 17,
                      logoWidth: isTabletOrDesktopSearch ? 34 : 28,
                      logoHeight: isTabletOrDesktopSearch ? 32 : 26,
                    ),
                  ),
                  if (isDesktopNav) ...<Widget>[
                    const SizedBox(width: 10),
                    Flexible(
                      flex: 0,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: navItemsList.map((item) {
                            final active = (route.view == AppView.category &&
                                    route.category == item.group) ||
                                (route.view == AppView.studio &&
                                    item.group == 'studio');
                            return InkWell(
                              onTap: () =>
                                  widget.store.navigateToGroup(item.group),
                              onLongPress: () =>
                                  _showDesktopMegaMenu(context, item),
                              child: Container(
                                height: 72,
                                padding: EdgeInsets.symmetric(
                                  horizontal: screenWidth < 1260 ? 8 : 12,
                                ),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      width: 4,
                                      color: active
                                          ? item.color
                                          : Colors.transparent,
                                    ),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    Text(
                                      item.label.toUpperCase(),
                                      style: TextStyle(
                                        fontSize: screenWidth < 1260 ? 12.5 : 13.5,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0.3,
                                        color: KidsCampColors.textPrimary,
                                      ),
                                    ),
                                    if (item.isNew)
                                      Transform.translate(
                                        offset: const Offset(2, -6),
                                        child: const Text(
                                          'NEW',
                                          style: TextStyle(
                                            fontSize: 9.5,
                                            fontWeight: FontWeight.w700,
                                            color: KidsCampColors.pink,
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
                    ),
                  ] else
                    const Spacer(),
                  if (isTabletOrDesktopSearch) ...<Widget>[
                    const SizedBox(width: 12),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 420),
                          child: _buildSearchInput(),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(width: 8),
                  if (!isTabletOrDesktopSearch)
                    IconButton(
                      onPressed: () => setState(
                        () => _mobileSearchOpen = !_mobileSearchOpen,
                      ),
                      icon: const Icon(Icons.search, size: 22),
                      color: KidsCampColors.textPrimary,
                      tooltip: 'Toggle search',
                      visualDensity: VisualDensity.compact,
                    ),
                  _HeaderActionIcon(
                    icon: Icons.person_outline,
                    label: widget.store.isLoggedIn ? 'Account' : 'Profile',
                    showLabel: isTabletOrDesktopSearch,
                    onTap: () => _showProfileMenu(context),
                  ),
                  _HeaderActionIcon(
                    icon: Icons.favorite_border,
                    label: 'Wishlist',
                    showLabel: isTabletOrDesktopSearch,
                    badgeCount: widget.store.wishlistCount,
                    onTap: () => showWishlistDrawer(
                      context,
                      store: widget.store,
                    ),
                  ),
                  _HeaderActionIcon(
                    icon: Icons.shopping_bag_outlined,
                    label: 'Bag',
                    showLabel: isTabletOrDesktopSearch,
                    badgeCount: widget.store.bagCount,
                    onTap: () => showBagDrawer(
                      context,
                      store: widget.store,
                    ),
                  ),
                ],
              ),
            ),
            if (!isTabletOrDesktopSearch && _mobileSearchOpen)
              Container(
                padding: const EdgeInsets.fromLTRB(12, 6, 12, 10),
                decoration: const BoxDecoration(
                  color: KidsCampColors.surfaceWhite,
                  border: Border(
                    top: BorderSide(color: KidsCampColors.surfaceInput),
                    bottom: BorderSide(color: KidsCampColors.border),
                  ),
                ),
                child: _buildSearchInput(autofocus: true),
              ),
            if (suggestions.isNotEmpty)
              Container(
                constraints: const BoxConstraints(maxHeight: 320),
                margin: EdgeInsets.symmetric(
                  horizontal: isTabletOrDesktopSearch ? 24 : 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: KidsCampColors.border),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: suggestions.length,
                  separatorBuilder: (_, _) => const Divider(
                    height: 1,
                    color: KidsCampColors.surfaceInput,
                  ),
                  itemBuilder: (_, idx) {
                    final prod = suggestions[idx];
                    return InkWell(
                      onTap: () => _selectSuggestion(prod),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        child: Row(
                          children: <Widget>[
                            SizedBox(
                              width: 38,
                              height: 48,
                              child: KcNetworkImage(
                                url: prod.searchImage,
                                fit: BoxFit.cover,
                                alignment: Alignment.topCenter,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Text(
                                    prod.brand,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: KidsCampColors.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    prod.productName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: KidsCampColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Rs. ${prod.price}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: KidsCampColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildSearchInput({bool autofocus = false}) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: KidsCampColors.surfaceInput,
        border: Border.all(color: KidsCampColors.surfaceInput),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: <Widget>[
          IconButton(
            onPressed: _submitSearch,
            icon: const Icon(Icons.search, size: 19),
            color: KidsCampColors.textSecondary,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
          ),
          Expanded(
            child: TextField(
              controller: _searchCtrl,
              focusNode: _searchFocus,
              autofocus: autofocus,
              textInputAction: TextInputAction.search,
              style: const TextStyle(
                fontSize: 13.5,
                color: KidsCampColors.textPrimary,
              ),
              decoration: const InputDecoration(
                hintText: 'Search for products, brands and more',
                hintStyle: TextStyle(
                  fontSize: 13,
                  color: KidsCampColors.textMuted,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.only(right: 10),
              ),
              onChanged: (_) => setState(() => _showSuggestions = true),
              onTap: () => setState(() => _showSuggestions = true),
              onSubmitted: (_) => _submitSearch(),
            ),
          ),
          if (_searchCtrl.text.isNotEmpty)
            IconButton(
              onPressed: () {
                _searchCtrl.clear();
                setState(() => _showSuggestions = false);
              },
              icon: const Icon(Icons.close, size: 16),
              color: KidsCampColors.textMuted,
              visualDensity: VisualDensity.compact,
            ),
        ],
      ),
    );
  }
}

class _HeaderActionIcon extends StatelessWidget {
  const _HeaderActionIcon({
    required this.icon,
    required this.label,
    required this.showLabel,
    required this.onTap,
    this.badgeCount = 0,
  });

  final IconData icon;
  final String label;
  final bool showLabel;
  final VoidCallback onTap;
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(icon, size: 22, color: KidsCampColors.textPrimary),
                if (showLabel) ...<Widget>[
                  const SizedBox(height: 2),
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ],
              ],
            ),
            if (badgeCount > 0)
              Positioned(
                top: -5,
                right: -6,
                child: Container(
                  constraints: const BoxConstraints(minWidth: 17, minHeight: 17),
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: KidsCampColors.pink,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '$badgeCount',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      height: 1.1,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
