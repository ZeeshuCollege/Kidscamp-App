import 'package:flutter/material.dart';
import '../../data/navigation_data.dart';
import '../../domain/models/navigation_item.dart';
import '../../state/kidscamp_store.dart';
import '../../theme/kidscamp_theme.dart';
import 'bag_drawer.dart';
import 'mandatory_update_dialog.dart';
import 'wishlist_drawer.dart';

class KidsCampNavDrawer extends StatefulWidget {
  const KidsCampNavDrawer({super.key, required this.store});

  final KidsCampStore store;

  @override
  State<KidsCampNavDrawer> createState() => _KidsCampNavDrawerState();
}

class _KidsCampNavDrawerState extends State<KidsCampNavDrawer> {
  String? _expandedGroup;

  void _navigateToGroup(String group) {
    Navigator.of(context).pop();
    widget.store.navigateToGroup(group);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: (MediaQuery.sizeOf(context).width * 0.86).clamp(240.0, 320.0),
      backgroundColor: KidsCampColors.surfaceWhite,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: SafeArea(
        child: ListenableBuilder(
          listenable: widget.store,
          builder: (context, _) {
            return ListView(
              padding: EdgeInsets.zero,
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.fromLTRB(18, 16, 10, 16),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: <Color>[
                        KidsCampColors.pink,
                        KidsCampColors.orangeGradientEnd,
                      ],
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const <Widget>[
                          Text(
                            'KidsCamp',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Fashion & Lifestyle',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close, color: Colors.white),
                        tooltip: 'Close menu',
                      ),
                    ],
                  ),
                ),
                ...navItemsList.map((NavItem item) {
                  final expanded = _expandedGroup == item.group;
                  return Container(
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: KidsCampColors.surfaceInput),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        InkWell(
                          onTap: () => _navigateToGroup(item.group),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 13,
                            ),
                            child: Row(
                              children: <Widget>[
                                Expanded(
                                  child: Row(
                                    children: <Widget>[
                                      Text(
                                        item.label,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 15,
                                          color: KidsCampColors.textPrimary,
                                        ),
                                      ),
                                      if (item.isNew) ...<Widget>[
                                        const SizedBox(width: 6),
                                        const Text(
                                          'NEW',
                                          style: TextStyle(
                                            color: KidsCampColors.pink,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                if (item.columns.isNotEmpty)
                                  InkWell(
                                    onTap: () => setState(() {
                                      _expandedGroup =
                                          expanded ? null : item.group;
                                    }),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      child: Text(
                                        expanded ? '−' : '+',
                                        style: const TextStyle(
                                          fontSize: 18,
                                          color: KidsCampColors.textSecondary,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                        if (expanded && item.columns.isNotEmpty)
                          Container(
                            width: double.infinity,
                            color: KidsCampColors.surfaceFooter,
                            padding: const EdgeInsets.fromLTRB(26, 8, 18, 14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: item.columns
                                  .expand((col) => col)
                                  .map((sec) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      if (sec.title != null &&
                                          sec.title!.isNotEmpty)
                                        GestureDetector(
                                          onTap: () =>
                                              _navigateToGroup(item.group),
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                bottom: 4),
                                            child: Text(
                                              sec.title!,
                                              style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w700,
                                                color: item.color,
                                              ),
                                            ),
                                          ),
                                        ),
                                      Wrap(
                                        spacing: 12,
                                        runSpacing: 4,
                                        children: sec.links.take(6).map((lnk) {
                                          return GestureDetector(
                                            onTap: () =>
                                                _navigateToGroup(item.group),
                                            child: Text(
                                              lnk.label,
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color:
                                                    KidsCampColors.textSecondary,
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                      ],
                    ),
                  );
                }),
                Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                          showWishlistDrawer(context, store: widget.store);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Text(
                            'Wishlist (${widget.store.wishlistCount})',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: KidsCampColors.textSecondary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                          showBagDrawer(context, store: widget.store);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Text(
                            'Shopping Bag (${widget.store.bagCount})',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: KidsCampColors.textSecondary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: KidsCampColors.surfaceFooter,
                          border: Border.all(color: KidsCampColors.border),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              widget.store.currentUser != null
                                  ? 'Hello ${widget.store.currentUser!.name}'
                                  : 'Welcome',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                                color: KidsCampColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              widget.store.currentUser != null
                                  ? widget.store.currentUser!.displayIdentifier
                                  : 'To access account and manage orders on KidsCamp',
                              style: const TextStyle(
                                fontSize: 12,
                                color: KidsCampColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 10),
                            if (widget.store.currentUser == null)
                              Row(
                                children: <Widget>[
                                  Expanded(
                                    child: OutlinedButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                        widget.store
                                            .navigate(const AppRoute.login());
                                      },
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: KidsCampColors.pink,
                                        side: const BorderSide(
                                            color: KidsCampColors.pink),
                                        backgroundColor: Colors.white,
                                      ),
                                      child: const Text(
                                        'LOGIN',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                        widget.store
                                            .navigate(const AppRoute.signup());
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: KidsCampColors.pinkCta,
                                        foregroundColor: Colors.white,
                                        elevation: 0,
                                      ),
                                      child: const Text(
                                        'SIGN UP',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            else
                              OutlinedButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  widget.store.logout();
                                },
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: KidsCampColors.pink,
                                  side: const BorderSide(
                                      color: KidsCampColors.border),
                                  backgroundColor: Colors.white,
                                ),
                                child: const Text(
                                  'LOGOUT',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            const Divider(
                                color: KidsCampColors.border, height: 18),
                            _drawerAccountLink('Orders', () {
                              Navigator.of(context).pop();
                              showBagDrawer(context, store: widget.store);
                            }),
                            _drawerAccountLink('KidsCamp Insider', () {
                              _navigateToGroup('kids');
                            }),
                            _drawerAccountLink('Gift Cards', () {
                              Navigator.of(context).pop();
                              widget.store.navigate(const AppRoute.home());
                            }),
                            _drawerAccountLink(
                              'App Updates (v${widget.store.currentVersion}+${widget.store.currentBuildNumber})',
                              () {
                                Navigator.of(context).pop();
                                showUpdateServerConfigDialog(
                                  context,
                                  store: widget.store,
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _drawerAccountLink(String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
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
}
