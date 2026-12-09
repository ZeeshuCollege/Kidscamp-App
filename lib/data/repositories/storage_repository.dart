import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/models/product.dart';
import '../../domain/models/user_account.dart';
import 'catalog_repository.dart';

class StorageRepository {
  StorageRepository({CatalogRepository? catalog})
      : _catalog = catalog ?? const CatalogRepository();

  static const String _wishlistKey = 'kc_wishlist';
  static const String _bagKey = 'kc_bag';
  static const String _userKey = 'kc_user';
  static const String _appliedVersionKey = 'kc_applied_version';
  static const String _appliedBuildKey = 'kc_applied_build';
  static const String _updateServerUrlKey = 'kc_update_server_url';

  final CatalogRepository _catalog;

  Future<List<String>> loadWishlistIds() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_wishlistKey);
      if (raw == null || raw.isEmpty) return <String>[];
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.map((e) => e.toString()).toList();
      }
    } catch (_) {}
    return <String>[];
  }

  Future<void> saveWishlistIds(List<String> ids) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_wishlistKey, jsonEncode(ids));
    } catch (_) {}
  }

  Future<List<BagItem>> loadBagItems() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_bagKey);
      if (raw == null || raw.isEmpty) return <BagItem>[];
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        final result = <BagItem>[];
        for (final entry in decoded) {
          if (entry is Map) {
            final id = entry['id']?.toString() ?? '';
            final size = entry['size']?.toString() ?? 'Onesize';
            final qty = (entry['qty'] as num?)?.toInt() ?? 1;
            final product = _catalog.findById(id);
            if (product != null && qty > 0) {
              result.add(BagItem(product: product, size: size, qty: qty));
            }
          }
        }
        return result;
      }
    } catch (_) {}
    return <BagItem>[];
  }

  Future<void> saveBagItems(List<BagItem> items) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _bagKey,
        jsonEncode(items.map((e) => e.toJson()).toList()),
      );
    } catch (_) {}
  }

  Future<UserAccount?> loadUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_userKey);
      if (raw == null || raw.isEmpty) return null;
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return UserAccount.fromJson(decoded);
      }
      if (decoded is Map) {
        return UserAccount.fromJson(Map<String, dynamic>.from(decoded));
      }
    } catch (_) {}
    return null;
  }

  Future<void> saveUser(UserAccount? user) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (user == null) {
        await prefs.remove(_userKey);
      } else {
        await prefs.setString(_userKey, jsonEncode(user.toJson()));
      }
    } catch (_) {}
  }

  Future<({String version, int buildNumber})?> loadAppliedVersion() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final v = prefs.getString(_appliedVersionKey);
      final b = prefs.getInt(_appliedBuildKey);
      if (v != null && b != null && b > 0) {
        return (version: v, buildNumber: b);
      }
    } catch (_) {}
    return null;
  }

  Future<void> saveAppliedVersion(String version, int buildNumber) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_appliedVersionKey, version);
      await prefs.setInt(_appliedBuildKey, buildNumber);
    } catch (_) {}
  }

  Future<String> loadUpdateServerUrl() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_updateServerUrlKey) ?? '';
    } catch (_) {
      return '';
    }
  }

  Future<void> saveUpdateServerUrl(String url) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final clean = url.trim();
      if (clean.isEmpty) {
        await prefs.remove(_updateServerUrlKey);
      } else {
        await prefs.setString(_updateServerUrlKey, clean);
      }
    } catch (_) {}
  }
}
