import 'package:flutter/material.dart';
import 'state/kidscamp_store.dart';
import 'theme/kidscamp_theme.dart';
import 'ui/screens/category_screen.dart';
import 'ui/screens/home_screen.dart';
import 'ui/screens/login_screen.dart';
import 'ui/screens/signup_screen.dart';
import 'ui/screens/studio_screen.dart';
import 'ui/widgets/coupon_sidebar.dart';
import 'ui/widgets/header_bar.dart';
import 'ui/widgets/mandatory_update_dialog.dart';
import 'ui/widgets/nav_drawer.dart';

class KidsCampApp extends StatelessWidget {
  const KidsCampApp({super.key, required this.store});

  final KidsCampStore store;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KidsCamp',
      debugShowCheckedModeBanner: false,
      theme: KidsCampTheme.build(),
      home: KidsCampShell(store: store),
    );
  }
}

class KidsCampShell extends StatefulWidget {
  const KidsCampShell({super.key, required this.store});

  final KidsCampStore store;

  @override
  State<KidsCampShell> createState() => _KidsCampShellState();
}

class _KidsCampShellState extends State<KidsCampShell>
    with WidgetsBindingObserver {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _updateDialogShown = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    widget.store.addListener(_syncUpdateDialog);
    widget.store.startUpdatePolling();
    WidgetsBinding.instance.addPostFrameCallback((_) => _syncUpdateDialog());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.store.removeListener(_syncUpdateDialog);
    widget.store.stopUpdatePolling();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      widget.store.checkForUpdateNow();
    }
  }

  void _syncUpdateDialog() {
    if (!mounted) return;
    final hasPending = widget.store.pendingMandatoryUpdate != null;
    if (hasPending && !_updateDialogShown) {
      _updateDialogShown = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || widget.store.pendingMandatoryUpdate == null) {
          _updateDialogShown = false;
          return;
        }
        showMandatoryUpdateDialog(context, store: widget.store).whenComplete(() {
          _updateDialogShown = false;
        });
      });
    } else if (!hasPending && _updateDialogShown) {
      _updateDialogShown = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && Navigator.of(context, rootNavigator: true).canPop()) {
          Navigator.of(context, rootNavigator: true).pop();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.store,
      builder: (context, _) {
        final route = widget.store.route;
        final toast = widget.store.toastMessage;

        return PopScope(
          canPop: !widget.store.canGoBack,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) {
              widget.store.goBack();
            }
          },
          child: Scaffold(
            key: _scaffoldKey,
            backgroundColor: KidsCampColors.surfaceWhite,
            drawer: KidsCampNavDrawer(store: widget.store),
            body: SafeArea(
              child: Stack(
                children: <Widget>[
                  Column(
                    children: <Widget>[
                      HeaderBar(
                        store: widget.store,
                        onOpenMenu: () =>
                            _scaffoldKey.currentState?.openDrawer(),
                      ),
                      Expanded(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 240),
                          switchInCurve: Curves.easeOutCubic,
                          child: KeyedSubtree(
                            key: ValueKey<AppRoute>(route),
                            child: switch (route.view) {
                              AppView.home => HomeScreen(store: widget.store),
                              AppView.category => CategoryScreen(
                                  store: widget.store,
                                  category: route.category,
                                ),
                              AppView.search => CategoryScreen(
                                  store: widget.store,
                                  category: 'men',
                                  searchQuery: route.query,
                                ),
                              AppView.studio =>
                                StudioScreen(store: widget.store),
                              AppView.login =>
                                LoginScreen(store: widget.store),
                              AppView.signup =>
                                SignupScreen(store: widget.store),
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (route.view != AppView.login &&
                      route.view != AppView.signup)
                    CouponSidebar(onNotify: widget.store.notify),
                  if (toast != null)
                    Positioned(
                      left: 16,
                      right: 16,
                      bottom: 24,
                      child: IgnorePointer(
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: KidsCampColors.textPrimary,
                              borderRadius: BorderRadius.circular(4),
                              boxShadow: <BoxShadow>[
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.22),
                                  blurRadius: 16,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Text(
                              toast,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
