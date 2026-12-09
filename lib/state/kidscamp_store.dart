import 'dart:async';
import 'package:flutter/foundation.dart';
import '../data/repositories/catalog_repository.dart';
import '../data/repositories/storage_repository.dart';
import '../data/services/update_service.dart';
import '../domain/models/product.dart';
import '../domain/models/update_info.dart';
import '../domain/models/user_account.dart';

enum AppView { home, category, search, studio, login, signup }

class AppRoute {
  const AppRoute.home()
      : view = AppView.home,
        category = 'men',
        query = '';

  const AppRoute.category(this.category)
      : view = AppView.category,
        query = '';

  const AppRoute.search(this.query)
      : view = AppView.search,
        category = 'men';

  const AppRoute.studio()
      : view = AppView.studio,
        category = 'studio',
        query = '';

  const AppRoute.login()
      : view = AppView.login,
        category = 'login',
        query = '';

  const AppRoute.signup()
      : view = AppView.signup,
        category = 'signup',
        query = '';

  final AppView view;
  final String category;
  final String query;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppRoute &&
          view == other.view &&
          category == other.category &&
          query == other.query;

  @override
  int get hashCode => Object.hash(view, category, query);
}

class KidsCampStore extends ChangeNotifier {
  KidsCampStore({
    CatalogRepository? catalog,
    StorageRepository? storage,
    UpdateService? updateService,
  })  : catalog = catalog ?? const CatalogRepository(),
        _storage = storage ?? StorageRepository(),
        _updateService = updateService ?? UpdateService();

  final CatalogRepository catalog;
  final StorageRepository _storage;
  final UpdateService _updateService;

  AppRoute _route = const AppRoute.home();
  AppRoute get route => _route;

  final List<AppRoute> _history = <AppRoute>[];

  List<String> _wishlistIds = <String>[];
  List<String> get wishlistIds => List<String>.unmodifiable(_wishlistIds);

  List<BagItem> _bagItems = <BagItem>[];
  List<BagItem> get bagItems => List<BagItem>.unmodifiable(_bagItems);

  bool _couponApplied = false;
  bool get couponApplied => _couponApplied;

  bool _orderConfirmed = false;
  bool get orderConfirmed => _orderConfirmed;

  String? _toastMessage;
  String? get toastMessage => _toastMessage;
  Timer? _toastTimer;

  UserAccount? _currentUser;
  UserAccount? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  String _currentVersion = '1.0.0';
  String get currentVersion => _currentVersion;

  int _currentBuildNumber = 1;
  int get currentBuildNumber => _currentBuildNumber;

  String _updateServerUrl = '';
  String get updateServerUrl => _updateServerUrl;

  UpdateInfo? _pendingMandatoryUpdate;
  UpdateInfo? get pendingMandatoryUpdate => _pendingMandatoryUpdate;

  bool _isUpdating = false;
  bool get isUpdating => _isUpdating;

  double _updateProgress = 0.0;
  double get updateProgress => _updateProgress;

  String _updateStatusText = '';
  String get updateStatusText => _updateStatusText;

  String? _updateError;
  String? get updateError => _updateError;

  Timer? _updatePollTimer;
  bool _checkingForUpdate = false;

  List<Product> get wishlistProducts => catalog.allProducts
      .where((p) => _wishlistIds.contains(p.id))
      .toList(growable: false);

  int get wishlistCount => _wishlistIds.length;

  int get bagCount => _bagItems.fold<int>(0, (acc, it) => acc + it.qty);

  int get totalMrp => _bagItems.fold<int>(
        0,
        (acc, it) =>
            acc + (it.product.mrp > 0 ? it.product.mrp : it.product.price) * it.qty,
      );

  int get totalSale => _bagItems.fold<int>(
        0,
        (acc, it) => acc + it.product.price * it.qty,
      );

  int get discountOnMrp => totalMrp - totalSale;

  int get couponDiscount =>
      (_couponApplied && totalSale >= 1999) ? 500 : 0;

  int get finalAmount => (totalSale - couponDiscount).clamp(0, 1 << 30);

  bool isWishlisted(String productId) => _wishlistIds.contains(productId);

  bool get canGoBack => _history.isNotEmpty;

  Future<void> hydrate() async {
    final ids = await _storage.loadWishlistIds();
    final bag = await _storage.loadBagItems();
    final user = await _storage.loadUser();
    final savedVer = await _storage.loadAppliedVersion();
    final installedVer = await _updateService.getInstalledAppVersion();
    final serverUrl = await _storage.loadUpdateServerUrl();

    _wishlistIds = ids;
    _bagItems = bag;
    _currentUser = user;
    _updateServerUrl = serverUrl;

    if (savedVer != null && savedVer.buildNumber > installedVer.buildNumber) {
      _currentVersion = savedVer.version;
      _currentBuildNumber = savedVer.buildNumber;
    } else {
      _currentVersion = installedVer.version;
      _currentBuildNumber = installedVer.buildNumber;
    }
    notifyListeners();
  }

  void startUpdatePolling() {
    if (UpdateService.disablePolling) return;
    _updatePollTimer?.cancel();
    checkForUpdateNow();
    _updatePollTimer = Timer.periodic(
      const Duration(seconds: 3),
      (_) => checkForUpdateNow(),
    );
  }

  void stopUpdatePolling() {
    _updatePollTimer?.cancel();
    _updatePollTimer = null;
  }

  Future<void> checkForUpdateNow() async {
    if (_checkingForUpdate || _isUpdating) return;
    _checkingForUpdate = true;
    try {
      final info = await _updateService.checkForUpdate(
        currentBuildNumber: _currentBuildNumber,
        customBaseUrl: _updateServerUrl,
      );
      if (info != null &&
          (_pendingMandatoryUpdate == null ||
              _pendingMandatoryUpdate!.buildNumber != info.buildNumber)) {
        _pendingMandatoryUpdate = info;
        _updateError = null;
        notifyListeners();
      }
    } finally {
      _checkingForUpdate = false;
    }
  }

  Future<void> setUpdateServerUrl(String url) async {
    _updateServerUrl = url.trim();
    await _storage.saveUpdateServerUrl(_updateServerUrl);
    notifyListeners();
    await checkForUpdateNow();
  }

  Future<void> applyMandatoryUpdate() async {
    final pending = _pendingMandatoryUpdate;
    if (pending == null || _isUpdating) return;

    _isUpdating = true;
    _updateProgress = 0.0;
    _updateStatusText = 'Preparing update...';
    _updateError = null;
    notifyListeners();

    try {
      final outcome = await _updateService.applyUpdate(
        pending,
        onProgress: (p, status) {
          _updateProgress = p;
          _updateStatusText = status;
          notifyListeners();
        },
      );

      if (outcome == 'PERMISSION_REQUIRED') {
        _updateStatusText =
            'Allow "Install unknown apps" for KidsCamp, then tap UPDATE NOW again.';
        _isUpdating = false;
        notifyListeners();
        return;
      }

      if (outcome == 'INSTALLER_LAUNCHED') {
        // Android installer takes over; once user completes install, app updates in-place
        // preserving SharedPreferences (kc_user, kc_wishlist, kc_bag).
        _updateStatusText = 'Complete the Android update prompt to finish.';
        _isUpdating = false;
        notifyListeners();
        return;
      }

      // Applied in-app (instant OTA / Web / iOS): persist version while keeping all user data intact
      _currentVersion = pending.version;
      _currentBuildNumber = pending.buildNumber;
      await _storage.saveAppliedVersion(_currentVersion, _currentBuildNumber);
      _pendingMandatoryUpdate = null;
      _isUpdating = false;
      _updateProgress = 0.0;
      _updateStatusText = '';
      final userSuffix = _currentUser != null
          ? ' Signed in as ${_currentUser!.name}.'
          : '';
      notify('Updated to KidsCamp v$_currentVersion!$userSuffix');
      notifyListeners();
    } catch (e) {
      _isUpdating = false;
      _updateError = 'Update failed: $e';
      _updateStatusText = '';
      notifyListeners();
    }
  }

  void loginWithMobile(String mobile) {
    final clean = mobile.trim();
    final user = UserAccount(
      name: 'KidsCamp Member',
      mobile: clean,
      provider: 'mobile',
    );
    _currentUser = user;
    _storage.saveUser(user);
    _history.clear();
    _route = const AppRoute.home();
    notify('Logged in with +91 $clean');
    notifyListeners();
  }

  void signupWithDetails({
    required String mobile,
    required String name,
    String email = '',
    String gender = '',
  }) {
    final user = UserAccount(
      name: name.trim(),
      mobile: mobile.trim(),
      email: email.trim(),
      gender: gender,
      provider: 'mobile',
    );
    _currentUser = user;
    _storage.saveUser(user);
    _history.clear();
    _route = const AppRoute.home();
    notify('Welcome to KidsCamp, ${user.name}!');
    notifyListeners();
  }

  void signInWithGoogle({
    required String name,
    required String email,
  }) {
    final user = UserAccount(
      name: name.trim(),
      email: email.trim(),
      provider: 'google',
    );
    _currentUser = user;
    _storage.saveUser(user);
    _history.clear();
    _route = const AppRoute.home();
    notify('Signed in with Google as ${user.name}');
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    _storage.saveUser(null);
    notify('Logged out of KidsCamp');
    notifyListeners();
  }

  void navigate(AppRoute next, {bool recordHistory = true}) {
    if (next == _route) return;
    if (recordHistory) {
      _history.add(_route);
    }
    _route = next;
    notifyListeners();
  }

  void navigateToGroup(String group) {
    if (group == 'studio') {
      navigate(const AppRoute.studio());
    } else {
      navigate(AppRoute.category(group));
    }
  }

  bool goBack() {
    if (_history.isEmpty) return false;
    _route = _history.removeLast();
    notifyListeners();
    return true;
  }

  void notify(String msg) {
    _toastTimer?.cancel();
    _toastMessage = msg;
    notifyListeners();
    _toastTimer = Timer(const Duration(milliseconds: 2600), () {
      if (_toastMessage == msg) {
        _toastMessage = null;
        notifyListeners();
      }
    });
  }

  void toggleWishlist(Product product) {
    if (_wishlistIds.contains(product.id)) {
      _wishlistIds = _wishlistIds.where((id) => id != product.id).toList();
      notify('Removed ${product.brand} from Wishlist');
    } else {
      _wishlistIds = <String>[..._wishlistIds, product.id];
      notify('Added ${product.brand} to Wishlist');
    }
    _storage.saveWishlistIds(_wishlistIds);
    notifyListeners();
  }

  void addToBag(Product product, [String? size]) {
    final chosenSize =
        size ?? (product.sizes.isNotEmpty ? product.sizes.first : 'Onesize');
    final idx = _bagItems.indexWhere(
      (x) => x.product.id == product.id && x.size == chosenSize,
    );
    if (idx != -1) {
      final copy = List<BagItem>.from(_bagItems);
      copy[idx] = copy[idx].copyWith(qty: copy[idx].qty + 1);
      _bagItems = copy;
    } else {
      _bagItems = <BagItem>[
        ..._bagItems,
        BagItem(product: product, size: chosenSize, qty: 1),
      ];
    }
    _orderConfirmed = false;
    _storage.saveBagItems(_bagItems);
    notify('Added ${product.brand} (Size $chosenSize) to Bag');
    notifyListeners();
  }

  void moveWishlistItemToBag(Product product) {
    final chosenSize =
        product.sizes.isNotEmpty ? product.sizes.first : 'Onesize';
    addToBag(product, chosenSize);
    _wishlistIds = _wishlistIds.where((id) => id != product.id).toList();
    _storage.saveWishlistIds(_wishlistIds);
    notifyListeners();
  }

  void updateBagQty(String productId, String size, int delta) {
    _bagItems = _bagItems
        .map((it) {
          if (it.product.id == productId && it.size == size) {
            return it.copyWith(qty: it.qty + delta);
          }
          return it;
        })
        .where((it) => it.qty > 0)
        .toList();
    if (totalSale < 1999) {
      _couponApplied = false;
    }
    _storage.saveBagItems(_bagItems);
    notifyListeners();
  }

  void removeFromBag(String productId, String size) {
    _bagItems = _bagItems
        .where((it) => !(it.product.id == productId && it.size == size))
        .toList();
    if (totalSale < 1999) {
      _couponApplied = false;
    }
    _storage.saveBagItems(_bagItems);
    notifyListeners();
  }

  void toggleCoupon() {
    if (totalSale < 1999) return;
    _couponApplied = !_couponApplied;
    notifyListeners();
  }

  void placeOrder() {
    if (_bagItems.isEmpty) return;
    _bagItems = <BagItem>[];
    _couponApplied = false;
    _orderConfirmed = true;
    _storage.saveBagItems(_bagItems);
    notify('Order placed successfully on KidsCamp!');
    notifyListeners();
  }

  void resetOrderConfirmed() {
    if (_orderConfirmed) {
      _orderConfirmed = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _toastTimer?.cancel();
    _updatePollTimer?.cancel();
    super.dispose();
  }
}
