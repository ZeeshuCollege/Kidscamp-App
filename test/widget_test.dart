import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kidscamp_app/app.dart';
import 'package:kidscamp_app/data/repositories/catalog_repository.dart';
import 'package:kidscamp_app/data/services/update_service.dart';
import 'package:kidscamp_app/state/kidscamp_store.dart';
import 'package:kidscamp_app/ui/widgets/header_bar.dart';
import 'package:kidscamp_app/ui/widgets/kc_network_image.dart';
import 'package:kidscamp_app/ui/widgets/product_card.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    KcImageConfig.disableNetworkImages = true;
    UpdateService.disablePolling = true;
  });

  tearDown(() {
    KcImageConfig.disableNetworkImages = false;
    UpdateService.disablePolling = false;
  });

  group('CatalogRepository & KidsCampStore', () {
    test('contains all 30 products across 6 categories', () {
      const repo = CatalogRepository();
      expect(repo.categories.keys.length, 6);
      expect(repo.allProducts.length, 30);
      for (final key in repo.categories.keys) {
        expect(repo.byCategory[key]?.length, 5);
      }
    });

    test('wishlist toggle, bag management, and KIDSCAMP500 coupon threshold', () {
      final store = KidsCampStore();
      addTearDown(store.dispose);

      final item = store.catalog.byCategory['men']!.first;
      store.toggleWishlist(item);
      expect(store.wishlistCount, 1);
      expect(store.isWishlisted(item.id), isTrue);

      store.moveWishlistItemToBag(item);
      expect(store.wishlistCount, 0);
      expect(store.bagCount, 1);

      // Price is 488, below 1999 threshold -> coupon should not apply.
      store.toggleCoupon();
      expect(store.couponApplied, isFalse);
      expect(store.couponDiscount, 0);

      // Increase quantity to 5 -> 488 * 5 = 2440 (>= 1999)
      for (var i = 0; i < 4; i++) {
        store.updateBagQty(item.id, item.sizes.first, 1);
      }
      expect(store.totalSale, item.price * 5);
      store.toggleCoupon();
      expect(store.couponApplied, isTrue);
      expect(store.couponDiscount, 500);
      expect(store.finalAmount, item.price * 5 - 500);

      store.placeOrder();
      expect(store.bagCount, 0);
      expect(store.orderConfirmed, isTrue);
    });
  });

  group('KidsCampApp Widget Tests (Mobile & Tablet)', () {
    testWidgets('Home renders on phone viewport and navigates to Category & Bag flow',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final store = KidsCampStore();
      addTearDown(store.dispose);

      await tester.pumpWidget(KidsCampApp(store: store));
      await tester.pumpAndSettle();

      // Header logo and coupon pill visible
      expect(find.text('KidsCamp'), findsOneWidget);
      expect(find.text('UPTO ₹500 OFF'), findsOneWidget);

      // Toggle coupon sidebar open then closed
      await tester.tap(find.text('UPTO ₹500 OFF'));
      await tester.pumpAndSettle();
      expect(find.text('KIDSCAMP500'), findsOneWidget);
      expect(find.text('₹500 OFF'), findsOneWidget);
      await tester.tap(find.text('UPTO ₹500 OFF'));
      await tester.pumpAndSettle();
      expect(find.text('KIDSCAMP500'), findsNothing);

      // Open drawer & navigate to Men category
      await tester.tap(find.byTooltip('Open menu'));
      await tester.pumpAndSettle();
      expect(find.text('Fashion & Lifestyle'), findsOneWidget);

      await tester.tap(find.text('Men'));
      await tester.pumpAndSettle();

      expect(find.text("Men's Collection"), findsOneWidget);
      expect(find.text('Roadster'), findsOneWidget);

      // Open product modal
      await tester.ensureVisible(find.text('Roadster'));
      await tester.tap(find.text('Roadster'));
      await tester.pumpAndSettle();
      expect(find.text('SELECT SIZE'), findsOneWidget);

      // Tapping ADD TO BAG without selecting size shows validation error
      await tester.ensureVisible(find.text('ADD TO BAG'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('ADD TO BAG'));
      await tester.pumpAndSettle();
      expect(find.text('Please select a size'), findsOneWidget);

      // Select size 40 and add to bag
      await tester.ensureVisible(find.text('40'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('40'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('ADD TO BAG'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('ADD TO BAG'));
      await tester.pumpAndSettle();

      expect(store.bagCount, 1);
      expect(find.text('1'), findsOneWidget);

      // Open Bag Drawer & place order
      await tester.tap(find.byIcon(Icons.shopping_bag_outlined));
      await tester.pumpAndSettle();
      expect(find.text('Shopping Bag (1 items)'), findsOneWidget);

      await tester.tap(find.text('PLACE ORDER'));
      await tester.pumpAndSettle();
      expect(find.text('Order Confirmed!'), findsOneWidget);

      await tester.tap(find.text('CONTINUE SHOPPING'));
      await tester.pumpAndSettle();

      // Test Wishlist flow from first ProductCard -> WishlistDrawer -> Move to Bag
      final cardWishlistBtn = find.descendant(
        of: find.byType(ProductCard).first,
        matching: find.byIcon(Icons.favorite_border),
      );
      await tester.ensureVisible(cardWishlistBtn);
      await tester.pumpAndSettle();
      await tester.tap(cardWishlistBtn);
      await tester.pumpAndSettle();
      expect(store.wishlistCount, 1);

      final headerWishlistBtn = find.descendant(
        of: find.byType(HeaderBar),
        matching: find.byIcon(Icons.favorite_border),
      );
      await tester.tap(headerWishlistBtn);
      await tester.pumpAndSettle();
      expect(find.text('My Wishlist (1 items)'), findsOneWidget);
      await tester.tap(find.text('MOVE TO BAG'));
      await tester.pumpAndSettle();
      expect(store.wishlistCount, 0);
      expect(store.bagCount, 1);

      // Let toast timer expire cleanly
      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('Studio lookbook and desktop/tablet layout render without overflow',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final store = KidsCampStore();
      addTearDown(store.dispose);

      await tester.pumpWidget(KidsCampApp(store: store));
      await tester.pumpAndSettle();

      // Desktop navbar shows STUDIO link
      expect(find.text('STUDIO'), findsOneWidget);
      await tester.tap(find.text('STUDIO'));
      await tester.pumpAndSettle();

      expect(find.text('KidsCamp Studio Lookbook'), findsOneWidget);
      expect(find.text('VIEW ALL 5 ›'), findsNWidgets(6));
    });

    testWidgets('Search, filter, and sort work across mobile category view',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final store = KidsCampStore();
      addTearDown(store.dispose);

      await tester.pumpWidget(KidsCampApp(store: store));
      await tester.pumpAndSettle();

      // Open mobile search bar & search for 'Roadster'
      await tester.tap(find.byTooltip('Toggle search'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Roadster');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();

      expect(find.text('Search: "Roadster"'), findsOneWidget);
      expect(find.text('Roadster'), findsOneWidget);

      // Switch to Women category via pill & open Filters sheet
      await tester.tap(find.text('WOMEN (5)'));
      await tester.pumpAndSettle();
      expect(find.text("Women's Collection"), findsOneWidget);

      await tester.tap(find.text('Filters'));
      await tester.pumpAndSettle();
      expect(find.text('Filter Products'), findsOneWidget);
      await tester.tap(find.text('Under Rs. 1,000'));
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('APPLY FILTERS'));
      await tester.pumpAndSettle();
      expect(find.text('Filters'), findsOneWidget);
      expect(find.text('(1)'), findsOneWidget);
    });

    testWidgets('Separate Login and Signup pages work with Myntra setup & Google',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final store = KidsCampStore();
      addTearDown(store.dispose);

      await tester.pumpWidget(KidsCampApp(store: store));
      await tester.pumpAndSettle();

      // Open profile menu & go to separate Login page
      await tester.tap(find.byIcon(Icons.person_outline));
      await tester.pumpAndSettle();
      await tester.tap(find.text('LOGIN'));
      await tester.pumpAndSettle();

      expect(find.text('Login'), findsOneWidget);
      expect(find.text('Continue with Google'), findsOneWidget);

      // Navigate to separate Signup page
      await tester.tap(find.text('Signup'));
      await tester.pumpAndSettle();
      expect(find.text('Complete your sign up'), findsOneWidget);
      expect(find.text('Sign up with Google'), findsOneWidget);

      // Create account on Signup page
      await tester.enterText(
          find.widgetWithText(TextField, 'Mobile Number*'), '9876543210');
      await tester.enterText(
          find.widgetWithText(TextField, 'Create Password*'), 'secret123');
      await tester.enterText(
          find.widgetWithText(TextField, 'Full Name*'), 'Priya Nair');
      await tester.ensureVisible(find.text('Male'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Male'));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('CREATE ACCOUNT'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('CREATE ACCOUNT'));
      await tester.pumpAndSettle();

      expect(store.isLoggedIn, isTrue);
      expect(store.currentUser?.name, 'Priya Nair');
      expect(store.currentUser?.gender, 'Male');

      // Logout and test Google sign-in on Login page
      await tester.tap(find.byIcon(Icons.person_outline));
      await tester.pumpAndSettle();
      expect(find.text('Hello Priya Nair'), findsOneWidget);
      await tester.tap(find.text('LOGOUT'));
      await tester.pumpAndSettle();
      expect(store.isLoggedIn, isFalse);

      await tester.tap(find.byIcon(Icons.person_outline));
      await tester.pumpAndSettle();
      await tester.tap(find.text('LOGIN'));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Continue with Google'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Continue with Google'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('CONTINUE').last);
      await tester.pumpAndSettle();
      expect(store.isLoggedIn, isTrue);
      expect(store.currentUser?.provider, 'google');

      await tester.pump(const Duration(seconds: 3));
    });

    testWidgets('ProductModal centers gallery image horizontally on mobile',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final store = KidsCampStore();
      addTearDown(store.dispose);
      store.navigate(const AppRoute.category('men'));

      await tester.pumpWidget(KidsCampApp(store: store));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Roadster'));
      await tester.tap(find.text('Roadster'));
      await tester.pumpAndSettle();

      final pageViewCenter = tester.getCenter(find.byType(PageView));
      expect(pageViewCenter.dx, closeTo(195.0, 2.0));
    });

    testWidgets(
        'Mandatory update popup appears and preserves login, bag, and wishlist after update',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      var serverTriggered = false;
      final mockClient = MockClient((req) async {
        if (req.url.path == '/api/update.json') {
          return http.Response(
            jsonEncode(<String, dynamic>{
              'version': serverTriggered ? '1.0.1' : '1.0.0',
              'buildNumber': serverTriggered ? 2 : 1,
              'mandatory': serverTriggered,
              'hasNewApk': false,
              'releaseNotes': 'Triggered via kdcupdate command.',
              'apkUrl': '/kidscamp.apk',
            }),
            200,
          );
        }
        return http.Response('Not Found', 404);
      });

      final store = KidsCampStore(
        updateService: UpdateService(client: mockClient),
      );
      addTearDown(store.dispose);

      // Sign in & add items to wishlist and bag before update
      store.signInWithGoogle(name: 'Riya Kapoor', email: 'riya@gmail.com');
      final prod = store.catalog.byCategory['women']!.first;
      store.toggleWishlist(prod);
      store.addToBag(prod, prod.sizes.first);

      await tester.pumpWidget(KidsCampApp(store: store));
      await tester.pumpAndSettle();

      // Simulate `kdcupdate` command publishing v1.0.1+2 mandatory update
      serverTriggered = true;
      await store.checkForUpdateNow();
      await tester.pumpAndSettle();

      expect(find.text('Update Required'), findsOneWidget);
      expect(find.text('MANDATORY'), findsOneWidget);
      expect(find.text('UPDATE NOW'), findsOneWidget);

      // Apply update
      await tester.tap(find.text('UPDATE NOW'));
      await tester.pumpAndSettle();

      // Dialog closed, version bumped, and user session + bag + wishlist preserved!
      expect(find.text('Update Required'), findsNothing);
      expect(store.currentVersion, '1.0.1');
      expect(store.currentBuildNumber, 2);
      expect(store.isLoggedIn, isTrue);
      expect(store.currentUser?.name, 'Riya Kapoor');
      expect(store.wishlistCount, 1);
      expect(store.bagCount, 1);

      await tester.pump(const Duration(seconds: 3));
    });
  });
}
