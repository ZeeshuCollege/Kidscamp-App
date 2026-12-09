# KidsCamp Mobile Application — Complete Technical & Functional Documentation

**Project Name:** `kidscamp_app`  
**Brand / Display Name:** KidsCamp (`www.kidscamp.com`)  
**Framework:** Flutter (Dart SDK `^3.13.3`, Flutter `3.47.4` stable)  
**Target Platforms:** Android (`com.kidscamp.kidscamp_app`), iOS, and Web (Chrome)  
**App Version (Baseline):** `1.0.0+1` (`pubspec.yaml`)  
**Release Artifact:** `kidscamp.apk` — `17.87 MB` (`18,738,493` bytes, `android-arm64` release APK at project root)

---

## Table of Contents
1. [Project Overview](#1-project-overview)
2. [Directory & File Structure](#2-directory--file-structure)
3. [Architecture & Layered Design](#3-architecture--layered-design)
4. [Design System, Theme & Custom Graphics](#4-design-system-theme--custom-graphics)
5. [Domain Models](#5-domain-models)
6. [State Management & Navigation (`KidsCampStore`)](#6-state-management--navigation-kidscampstore)
7. [Local Persistence (`StorageRepository`)](#7-local-persistence-storagerepository)
8. [Screens & Interactive UI Components](#8-screens--interactive-ui-components)
9. [Complete Catalog, Navigation, Homepage & Footer Data](#9-complete-catalog-navigation-homepage--footer-data)
10. [Auto-Update System (`kdcupdate` + `UpdateService`)](#10-auto-update-system-kdcupdate--updateservice)
11. [Platform Configurations (Android, iOS, Web)](#11-platform-configurations-android-ios-web)
12. [Dependencies, Testing & Build Commands](#12-dependencies-testing--build-commands)

---

## 1. Project Overview

KidsCamp is a cross-platform e-commerce fashion and lifestyle mobile application rewritten from a React + Vite web application into native Flutter (Dart) for Android and iOS (with Web platform support also generated). It replicates the visual language, color palette, responsive layout rules, catalog data, navigation megamenu, lookbook, shopping bag, wishlist, coupon engine, and footer guide of the original KidsCamp storefront, while adding:

- Native Android & iOS persistence via `SharedPreferences`
- Separate Myntra-style **Login** and **Signup** pages with **Google Sign-In**
- Centered mobile product gallery inside the product detail sheet
- Built-in **Auto-Update System** triggered from any terminal via the `kdcupdate` command, displaying a non-dismissible mandatory update popup while preserving login session, shopping bag, and wishlist data
- Single `< 20 MB` release APK (`kidscamp.apk`) built with R8 code/resource shrinking and Dart debug symbol splitting

---

## 2. Directory & File Structure

```text
kidscamp_app/
├── kidscamp.apk                                     # Single arm64 release APK (17.87 MB / 18,738,493 bytes)
├── kidscamp.md                                      # This complete application specification
├── pubspec.yaml                                     # Package manifest & dependencies
├── analysis_options.yaml                            # Dart static analysis & flutter_lints configuration
├── android/
│   ├── gradle.properties                            # JVM args, AndroidX, kotlin.incremental=false
│   └── app/
│       ├── build.gradle.kts                         # Namespace, min/target/compile SDK, R8 minify & shrinkResources
│       ├── proguard-rules.pro                       # Flutter & Play Core R8 keep/dontwarn rules
│       └── src/main/
│           ├── AndroidManifest.xml                  # Permissions, usesCleartextTraffic, FileProvider
│           ├── res/xml/file_paths.xml               # FileProvider cache/files paths for APK install
│           └── kotlin/com/kidscamp/kidscamp_app/
│               └── MainActivity.kt                  # MethodChannel ("com.kidscamp.kidscamp_app/updater")
├── ios/
│   └── Runner/
│       └── Info.plist                               # KidsCamp display name & NSAllowsLocalNetworking ATS
├── web/
│   ├── index.html                                   # Web entrypoint
│   └── manifest.json                                # PWA metadata
├── tool/
│   ├── kdcupdate.mjs                                # Node.js CLI & HTTP update server (port 4777)
│   └── update_manifest.json                         # Persisted update server manifest
├── test/
│   └── widget_test.dart                             # 8 unit & widget tests
└── lib/
    ├── main.dart                                    # Entrypoint: initializes WidgetsFlutterBinding, hydrates store, runs KidsCampApp
    ├── app.dart                                     # MaterialApp + KidsCampShell (SafeArea, Drawer, Header, Router, CouponSidebar, Toast, UpdateObserver)
    ├── theme/
    │   └── kidscamp_theme.dart                      # KidsCampColors, KidsCampButtons, KidsCampTheme
    ├── domain/models/
    │   ├── product.dart                             # CategoryMeta, Product, BagItem
    │   ├── homepage_node.dart                       # HomepageNode, HomepageBanner, HomepageContainer, HomepageCarousel
    │   ├── navigation_item.dart                     # NavItem, NavSection, NavLink
    │   ├── footer_models.dart                       # PopularSearch, FooterCategoryLink, GuideSpan, GuideBlockType, FooterGuideBlock
    │   ├── user_account.dart                        # UserAccount (name, mobile, email, gender, provider)
    │   └── update_info.dart                         # UpdateInfo (version, buildNumber, mandatory, hasNewApk, releaseNotes, apkUrl, baseUrl)
    ├── data/
    │   ├── catalog_data.dart                        # categoryMetaMap (6 categories), catalogByCategoryMap (30 products), allCatalogProducts
    │   ├── homepage_data.dart                       # homepageSections (17 containers, 68 banners, 1 carousel)
    │   ├── navigation_data.dart                     # navItemsList (7 nav items, 71 sections, 339 links)
    │   ├── footer_data.dart                         # popularSearchesList (47 links), footerGuideBlocks (50 rich-text blocks)
    │   ├── repositories/
    │   │   ├── catalog_repository.dart              # Category lookup, search, filtering, sorting
    │   │   └── storage_repository.dart              # SharedPreferences persistence for wishlist, bag, user, version, server URL
    │   └── services/
    │       └── update_service.dart                  # Update polling, candidate URLs, APK download & native installer / OTA apply
    ├── state/
    │   └── kidscamp_store.dart                      # Central ChangeNotifier store + AppView/AppRoute routing
    └── ui/
        ├── screens/
        │   ├── home_screen.dart                     # Responsive homepage banners + OMG Deals carousel + Footer
        │   ├── category_screen.dart                 # Category PLP & Search Results with filters, sort & product grid
        │   ├── studio_screen.dart                   # KidsCamp Studio Lookbook (all 6 categories x 5 curated items)
        │   ├── login_screen.dart                    # Myntra-style Mobile + OTP + Google Login page
        │   └── signup_screen.dart                   # Myntra-style Signup page + Gender chips + Google Sign-Up
        └── widgets/
            ├── header_bar.dart                      # Responsive header, nav links, desktop megamenu, profile menu, live search suggestions
            ├── nav_drawer.dart                      # Left mobile navigation drawer with expandable categories & account actions
            ├── product_card.dart                    # 3:4 card, rating pill, top-right wishlist toggle, brand/title/price/MRP/discount/sizes
            ├── product_modal.dart                   # Bottom sheet modal with centered gallery, size selector, Add to Bag & Wishlist
            ├── wishlist_drawer.dart                 # Right slide-over drawer with Move to Bag & Remove
            ├── bag_drawer.dart                      # Right slide-over bag with qty stepper, KIDSCAMP500 coupon, price breakdown, Place Order
            ├── coupon_sidebar.dart                  # Floating UPTO ₹500 OFF pill/tab & gradient coupon panel with clipboard copy
            ├── footer_section.dart                  # Multi-column footer, app badges, social links, promises, popular searches, office & guide
            ├── auth_shared.dart                     # AuthCardScaffold, MobileNumberField, MyntraAuthPromoBanner, GoogleLogoMark, GoogleAuthButton, Google dialog
            ├── mandatory_update_dialog.dart         # Non-dismissible Mandatory Update dialog + Update Server LAN URL config dialog
            ├── kidscamp_logo.dart                   # CustomPainter KidsCamp M-mark, gradient wordmark & StudioWordmark
            ├── kc_network_image.dart                # CachedNetworkImage + SvgPicture.network wrapper with test override & fallback
            └── dashed_border_box.dart               # CustomPainter dashed rectangle border container
```

**Global CLI Wrappers (installed on system `PATH`):**
- `C:\Users\pinja\.local\bin\kdcupdate.cmd` — Windows Batch wrapper invoking `node "d:\CodeSupa\Kidscamp App\kidscamp_app\tool\kdcupdate.mjs" %*`
- `C:\Users\pinja\.local\bin\kdcupdate.ps1` — PowerShell wrapper invoking `node "d:\CodeSupa\Kidscamp App\kidscamp_app\tool\kdcupdate.mjs" @args`

---

## 3. Architecture & Layered Design

The app follows a clean **MVVM / Store-Repository-Service** separation:

1. **Entrypoint (`lib/main.dart`)**:
   - Calls `WidgetsFlutterBinding.ensureInitialized()`.
   - Instantiates `KidsCampStore()`, awaits `store.hydrate()` to load persisted wishlist, shopping bag, user account, applied version, and custom update server URL from `SharedPreferences`.
   - Mounts `KidsCampApp(store: store)`.
2. **Root Shell (`lib/app.dart`)**:
   - `KidsCampApp` configures `MaterialApp` (`title: 'KidsCamp'`, `debugShowCheckedModeBanner: false`, `theme: KidsCampTheme.build()`).
   - `KidsCampShell` (`StatefulWidget` with `WidgetsBindingObserver`):
     - Intercepts Android hardware/gesture back via `PopScope(canPop: !widget.store.canGoBack)` calling `widget.store.goBack()`.
     - Starts background update polling (`widget.store.startUpdatePolling()`) and re-checks on app resume (`AppLifecycleState.resumed`).
     - Watches `pendingMandatoryUpdate` to automatically open/close the non-dismissible `MandatoryUpdateDialog`.
     - Renders `Scaffold` with `KidsCampNavDrawer`, `SafeArea` -> `HeaderBar` + `AnimatedSwitcher` (240ms `easeOutCubic`) switching among the 6 `AppView` screens, `CouponSidebar` overlay (hidden on `login`/`signup` views so CTAs remain unobstructed), and a bottom-centered floating toast overlay (`#282C3F`).
3. **State Layer (`lib/state/kidscamp_store.dart`)**:
   - Single `ChangeNotifier` (`KidsCampStore`) owning navigation history, cart/wishlist/auth state, coupon eligibility, toast timer, and OTA/APK update state.
4. **Data & Services Layer (`lib/data/`)**:
   - Static compiled Dart datasets (`catalog_data.dart`, `homepage_data.dart`, `navigation_data.dart`, `footer_data.dart`) for zero-latency frame-1 rendering.
   - `CatalogRepository`: pure search, filtering, and sorting.
   - `StorageRepository`: JSON serialization over `SharedPreferences`.
   - `UpdateService`: HTTP polling, streamed APK downloads with progress callbacks, and Android `MethodChannel` integration.
5. **UI Layer (`lib/ui/`)**:
   - Reactive via `ListenableBuilder(listenable: store, ...)` and responsive via `LayoutBuilder` and `MediaQuery.sizeOf(context)`.

---

## 4. Design System, Theme & Custom Graphics

### Color Palette (`KidsCampColors` in `lib/theme/kidscamp_theme.dart`)

| Constant | Hex Value | Usage |
|---|---|---|
| `pink` | `#FF3F6C` | Brand primary accent, active category pills, wishlist heart, coupon border, links |
| `pinkCta` | `#FF3E6C` | Primary CTA buttons (`ADD TO BAG`, `PLACE ORDER`, `CONTINUE`, `CREATE ACCOUNT`, `UPDATE NOW`) |
| `orangeGradientEnd` | `#FF5722` | KidsCamp wordmark & mobile drawer header gradient end |
| `textPrimary` | `#282C3F` | Primary headings, brand names, prices, toast background |
| `textSecondary` | `#535766` | Product titles, subtitles, coupon tab background |
| `textMuted` | `#7E818C` | Strikethrough MRP, muted captions |
| `textLight` | `#94969F` | Breadcrumb separators, input hints, footer legal text |
| `textFooter` | `#696B79` | Footer links & promises |
| `discountOrange` | `#FF905A` | Discount labels e.g. `(69% OFF)` |
| `ratingTeal` | `#14958F` | Star icon inside rating badges |
| `successGreen` | `#03A685` | `"inclusive of all taxes"`, MRP/coupon savings, order confirmed checkmark |
| `linkBlue` | `#526CD0` | Footer `"Contact Us"` and `"080-40011450"` telephone |
| `border` | `#EAEAEC` | Standard hairline dividers, card borders |
| `borderSoft` | `#EDEBEF` | PLP filter sidebar & grid borders |
| `borderInput` | `#D4D5D9` | Dropdowns, outline buttons, input borders |
| `borderSize` | `#BFC0C6` | Unselected size circle borders |
| `surfaceWhite` | `#FFFFFF` | Main scaffold, header, cards, modals |
| `surfaceInput` | `#F5F5F6` | Search bar background, image placeholder background |
| `surfaceFooter` | `#FAFBFC` | Footer background, bag price summary footer, drawer account card |
| `couponGradStart` | `#FDE3F3` | Coupon panel & Auth promo banner gradient start |
| `couponGradEnd` | `#FEF9E5` | Coupon panel & Auth promo banner gradient end |
| `couponDark` | `#3E4152` | Coupon headline (`₹500 OFF`), carousel arrows |

### Typography & Theme (`KidsCampTheme.build()`)
- `useMaterial3: true`
- `fontFamilyFallback`: `['Assistant', 'Roboto', 'SF Pro Text', 'Helvetica Neue', 'sans-serif']`
- `ColorScheme.fromSeed(seedColor: KidsCampColors.pink, primary: KidsCampColors.pink, surface: KidsCampColors.surfaceWhite, onSurface: KidsCampColors.textPrimary)`
- `CheckboxThemeData` & `RadioThemeData` themed with `KidsCampColors.pink`.

### Shared Button Styles (`KidsCampButtons`)
- `KidsCampButtons.pink({double radius = 4, EdgeInsetsGeometry padding = EdgeInsets.symmetric(vertical: 14)})`: Flat (`elevation: 0`), `#FF3E6C` background, white foreground, 60% alpha disabled state.
- `KidsCampButtons.outline({Color borderColor = #D4D5D9, Color foregroundColor = #282C3F, double radius = 4, EdgeInsetsGeometry padding})`: White background, configurable border/foreground.

### Custom Painters & Graphics
1. **`KidsCampLogoMark` (`lib/ui/widgets/kidscamp_logo.dart`)**:
   - Vector `CustomPainter` scaled from a `44x36` coordinate box drawing two rounded-cap/join stroked paths with linear gradients (`#FF3F6C → #FF527B → #FD913C` and `#E72744 → #FF7C2E`) matching the website's SVG logo.
   - `KidsCampWordmark` combines `KidsCampLogoMark` with a `ShaderMask` gradient text `"KidsCamp"`.
2. **`StudioWordmark` (`lib/ui/widgets/kidscamp_logo.dart`)**:
   - Loads `https://constant.myntassets.com/web/assets/img/studio-logo-new.svg` (`96x28`) via `KcNetworkImage` (`flutter_svg`), falling back cleanly to a bordered `"STUDIO"` badge widget when offline or in tests.
3. **`GoogleLogoMark` (`lib/ui/widgets/auth_shared.dart`)**:
   - Vector `CustomPainter` rendering the 4-color Google `'G'` icon (`#EA4335` red, `#FBBC05` yellow, `#34A853` green, `#4285F4` blue arc & bar).
4. **`DashedBorderBox` (`lib/ui/widgets/dashed_border_box.dart`)**:
   - Vector `CustomPainter` walking `Path.computeMetrics()` to draw dashed rounded/rectangular borders (used on the `KIDSCAMP500` coupon badge in `CouponSidebar` and coupon apply box in `BagDrawer`).
5. **`KcNetworkImage` (`lib/ui/widgets/kc_network_image.dart`)**:
   - Uses `CachedNetworkImage` for raster images (`jpg`, `png`, `gif`) and `SvgPicture.network` for `.svg` URLs.
   - Exposes `static bool disableNetworkImages = false` for deterministic widget testing without HTTP requests.

---

## 5. Domain Models

- **`CategoryMeta`** (`lib/domain/models/product.dart`): `title`, `subtitle`.
- **`Product`** (`lib/domain/models/product.dart`): `id`, `categoryGroup`, `articleCategory`, `brand`, `productName`, `primaryColour`, `price`, `mrp`, `discountDisplayLabel`, `rating`, `ratingCount`, `sizes`, `searchImage`, `images`. Computed getters: `galleryImages` (falls back to `[searchImage]`), `discountRatio` (`(mrp - price) / mrp`).
- **`BagItem`** (`lib/domain/models/product.dart`): `product`, `size`, `qty`; supports `copyWith({int? qty})` and `toJson()` (`{'id': ..., 'size': ..., 'qty': ...}`).
- **`HomepageNode`** (`lib/domain/models/homepage_node.dart`, sealed class):
  - `HomepageBanner`: `src`, `targetCategory`, `ratio` (parses `"W*H"` into `aspectRatio`, defaulting to `16 / 9`).
  - `HomepageContainer`: `children`, `paddingLeft`, `paddingRight`, `paddingTop`, `paddingBottom`.
  - `HomepageCarousel`: `slides` (`List<HomepageContainer>`).
- **`NavItem` / `NavSection` / `NavLink`** (`lib/domain/models/navigation_item.dart`): `label`, `group`, `color`, `isNew`, `columns` (`List<List<NavSection>>`).
- **`FooterModels`** (`lib/domain/models/footer_models.dart`): `PopularSearch` (`label`, `targetCategory`), `FooterCategoryLink`, `GuideSpan` (`text`, `bold`, `isLink`), `GuideBlockType` (`heading`, `subheading`, `paragraph`, `bulletItem`), `FooterGuideBlock`.
- **`UserAccount`** (`lib/domain/models/user_account.dart`): `name`, `mobile`, `email`, `gender`, `provider` (`'mobile'` or `'google'`), `displayIdentifier` getter, `toJson()` / `fromJson()`.
- **`UpdateInfo`** (`lib/domain/models/update_info.dart`): `version`, `buildNumber`, `mandatory`, `hasNewApk`, `releaseNotes`, `apkUrl`, `baseUrl`.

---

## 6. State Management & Navigation (`KidsCampStore`)

### Routes (`AppView` & `AppRoute`)
| View | Route Constructor | Rendered Screen |
|---|---|---|
| `AppView.home` | `AppRoute.home()` | `HomeScreen` |
| `AppView.category` | `AppRoute.category(category)` | `CategoryScreen(category: category)` |
| `AppView.search` | `AppRoute.search(query)` | `CategoryScreen(category: 'men', searchQuery: query)` |
| `AppView.studio` | `AppRoute.studio()` | `StudioScreen` |
| `AppView.login` | `AppRoute.login()` | `LoginScreen` |
| `AppView.signup` | `AppRoute.signup()` | `SignupScreen` |

- `navigate(AppRoute next, {bool recordHistory = true})` pushes `_route` onto `_history` and transitions via `AnimatedSwitcher`.
- `navigateToGroup(String group)` maps `'studio'` → `AppRoute.studio()`, otherwise `AppRoute.category(group)`.
- `goBack()` pops `_history` when `canGoBack` is `true` (hooked to `PopScope` in `KidsCampShell`).

### Cart, Wishlist & Coupon Rules
- **Wishlist (`wishlistIds`)**:
  - `toggleWishlist(Product)` adds/removes product ID, persists to `kc_wishlist`, shows toast (`"Added <Brand> to Wishlist"` or `"Removed <Brand> from Wishlist"`).
  - `moveWishlistItemToBag(Product)` adds first available size (or `'Onesize'`) to bag and removes item from wishlist.
- **Shopping Bag (`bagItems`)**:
  - Keyed by `(product.id, size)`.
  - `addToBag(Product, [String? size])` increments `qty` if `(id, size)` exists, else appends `qty: 1`, clears `orderConfirmed`, persists to `kc_bag`, shows toast `"Added <Brand> (Size <size>) to Bag"`.
  - `updateBagQty(productId, size, delta)` removes items whose `qty <= 0`, auto-disables `couponApplied` if `totalSale < 1999`, persists.
  - `removeFromBag(productId, size)` removes line item, auto-disables `couponApplied` if `totalSale < 1999`, persists.
  - **Pricing**:
    - `totalMrp = Σ ((mrp > 0 ? mrp : price) * qty)`
    - `totalSale = Σ (price * qty)`
    - `discountOnMrp = totalMrp - totalSale`
    - `couponDiscount = (couponApplied && totalSale >= 1999) ? 500 : 0`
    - `finalAmount = max(0, totalSale - couponDiscount)`
  - `placeOrder()` clears `bagItems`, resets `couponApplied = false`, sets `orderConfirmed = true`, persists empty bag, shows toast `"Order placed successfully on KidsCamp!"`.

### Authentication Actions
- `loginWithMobile(String mobile)` → creates `UserAccount(name: 'KidsCamp Member', mobile: mobile, provider: 'mobile')`, saves to `kc_user`, clears history, navigates Home, shows toast `"Logged in with +91 <mobile>"`.
- `signupWithDetails({mobile, name, email, gender})` → saves full `UserAccount`, clears history, navigates Home, shows toast `"Welcome to KidsCamp, <name>!"`.
- `signInWithGoogle({name, email})` → saves `UserAccount(provider: 'google')`, clears history, navigates Home, shows toast `"Signed in with Google as <name>"`.
- `logout()` → clears `kc_user`, shows toast `"Logged out of KidsCamp"`.

---

## 7. Local Persistence (`StorageRepository`)

All client state is persisted in `SharedPreferences` (`lib/data/repositories/storage_repository.dart`):

| Preference Key | Type | Contents |
|---|---|---|
| `kc_wishlist` | JSON `String` | `List<String>` of wishlisted product IDs |
| `kc_bag` | JSON `String` | `List<Map>` of `{'id', 'size', 'qty'}` resolved back against `CatalogRepository` |
| `kc_user` | JSON `String` | Serialized `UserAccount` (`name`, `mobile`, `email`, `gender`, `provider`) |
| `kc_applied_version` | `String` | Latest applied semantic version (e.g. `"1.0.1"`) |
| `kc_applied_build` | `int` | Latest applied build number (reconciled with native `versionCode` on startup) |
| `kc_update_server_url` | `String` | Optional custom LAN update server URL entered by user |

---

## 8. Screens & Interactive UI Components

### 8.1 Header (`HeaderBar`) & Mobile Drawer (`KidsCampNavDrawer`)
- **Responsive Header Breakpoints**:
  - `< 768px` (Phone): Height `60px`. Shows hamburger menu icon, `KidsCampWordmark`, search toggle button (expands full-width autofocused search bar below header), Profile icon, Wishlist icon + badge, and Bag icon + badge.
  - `768px – 1023px` (Tablet): Height `60px`. Hamburger menu, `KidsCampWordmark`, inline search bar (`maxWidth: 420`), labeled Profile/Account, Wishlist, and Bag actions.
  - `>= 1024px` (Desktop / Large Tablet): Height `72px`. `KidsCampWordmark`, horizontal category bar (`MEN`, `WOMEN`, `KIDS`, `HOME`, `BEAUTY`, `GENZ`, `STUDIO NEW`) with colored active bottom borders (`4px`) and long-press megamenu / Studio preview dialog, inline search bar, and labeled actions.
- **Live Search Autocomplete**: Queries `CatalogRepository.search(q, limit: 6)` matching `brand`, `productName`, `articleCategory`, or `categoryGroup`; tapping a suggestion opens `ProductModal`, submitting navigates to `AppRoute.search(q)`.
- **Profile Menu**: Shows `"Welcome"` (or `"Hello <name>"` + identifier when logged in), `"LOGIN"` / `"SIGN UP"` buttons (or `"LOGOUT"`), `"Orders"` (opens Bag), `"Wishlist (N)"`, `"KidsCamp Insider"` (Kids category), `"Gift Cards"` (Home), and `"Check for Updates (vX.Y.Z+B)"`.
- **Mobile Navigation Drawer (`KidsCampNavDrawer`)**: Pink-to-orange gradient header (`"KidsCamp / Fashion & Lifestyle"`), all 7 `navItemsList` categories with `+`/`−` expandable sub-sections and colored titles, quick links to Wishlist & Bag, and embedded Account card (`LOGIN`, `SIGN UP` / `LOGOUT`, `Orders`, `KidsCamp Insider`, `Gift Cards`, `App Updates`).

### 8.2 Home Screen (`HomeScreen`)
- Renders all 17 `HomepageContainer` nodes, 68 `HomepageBanner` tiles, and 1 `HomepageCarousel` (OMG Deals).
- **Responsive Column Mapping (`_colsForWidth`)**:
  - `count <= 1`: `1` column across all widths
  - `count == 2`: `2` columns across all widths
  - `count == 3`: `3` columns across all widths
  - `count >= 4`: `2` columns on `< 640px`, `3` columns on `640–1023px`, `count` columns on `>= 1024px`
- **Responsive Padding (`_horizontalPadForWidth`)**:
  - Desktop (`>= 1024px`): `paddingLeft` / `paddingRight` from node (`50px` or `30px`)
  - Tablet (`640–1023px`): `16px` if desktop is `30px`, else `20px`
  - Mobile (`< 640px`): `8px` if desktop is `30px`, else `10px`
- **OMG Deals Carousel (`_OmgDealsCarousel`)**:
  - `PageView.builder` with 4 slides, auto-advances every `5.5 seconds` (`Timer.periodic`), circular prev/next buttons (`30px` on mobile, `40px` on wider screens), and animated pill dot indicators (`22x8` active, `8x8` inactive).

### 8.3 Category & Search Results (`CategoryScreen` + `ProductCard`)
- Breadcrumb (`Home / <Category or Search Results>`), category switcher pills (`MEN (5)`, `WOMEN (5)`, `KIDS (5)`, `HOME (5)`, `BEAUTY (5)`, `GENZ (5)`), item count toolbar, mobile `Filters (N)` bottom sheet trigger (`< 768px`) or persistent left sidebar (`200px` on `768–959px`, `240px` on `>= 960px`).
- **Filters**: Dynamic `Brand` checkboxes (`availableBrands`), `Price` radio group (`Under Rs. 500`, `Under Rs. 1,000`, `Under Rs. 2,000`, `Reset price`), `CLEAR ALL`, and `APPLY FILTERS (N)`.
- **Sorting (`ProductSortOption`)**: `Recommended`, `Better Discount`, `Price: Low to High`, `Price: High to Low`, `Customer Rating`.
- **Responsive Product Grid**: `2` cols (`< 768px`, aspect ratio `0.45`), `3` cols (`768–959px`), `4` cols (`960–1219px`), `5` cols (`>= 1220px`, aspect ratio `0.49`).
- **ProductCard**: `3:4` image, bottom-left rating pill (`rating ★ | formattedCount` e.g. `11.4k`), top-right circular wishlist heart button, bold brand, 1-line truncated title, price (`Rs. X`), strikethrough MRP, orange discount label, and `Sizes: ...` line.

### 8.4 Studio Lookbook (`StudioScreen`)
- Header displaying `StudioWordmark`, `"KidsCamp Studio Lookbook"`, `"Curated 5-piece edits across every KidsCamp category"`, and `"BACK TO HOME"` button.
- Iterates all 6 `catalogByCategoryMap` entries showing category title, subtitle + `"· 5 curated items"`, `"VIEW ALL 5 ›"` button, and the 5-card product grid (`2`/`3`/`4`/`5` columns).

### 8.5 Product Detail Modal (`ProductModal`)
- Shown via `showModalBottomSheet` (`maxHeight: 92%`, `maxWidth: 920`).
- Wide (`>= 680px`): 2-column side-by-side layout; Mobile (`< 680px`): vertical stacked layout.
- **Centered Gallery**: Full-width `#F5F5F6` stage with centered `3:4` `PageView.builder` swipeable gallery + centered `56x74` horizontal thumbnail strip (`#FF3F6C` border on active thumbnail).
- Displays brand, product name, rating box (`4.3 ★ | 11,367 Ratings`), `₹price`, `MRP ₹mrp`, discount label, `"inclusive of all taxes"`, circular `SELECT SIZE` pills (auto-selects when `sizes.length == 1`, displays `"Please select a size"` error if omitted), `ADD TO BAG` and `♡ WISHLIST` / `♥ WISHLISTED` buttons, and delivery/returns/colour details.

### 8.6 Login & Signup Pages (`LoginScreen` & `SignupScreen`)
- **Separate routes (`AppView.login` & `AppView.signup`)** built inside `AuthCardScaffold` (`maxWidth: 420`, gradient pink-cream backdrop, `MyntraAuthPromoBanner` header).
- **Login Page (`LoginScreen`)**:
  - `"Login or Signup"` header (links to Signup page).
  - Step 1: `+91` 10-digit `MobileNumberField` + `MyntraTermsNotice` + `CONTINUE` button.
  - Step 2: `"Verify with OTP sent to +91 ..."` + `CHANGE` + 4-digit numeric OTP input (`Demo OTP: 1234`) + `RESEND OTP` + `VERIFY & LOGIN`.
  - `OR` divider + `Continue with Google` (`GoogleAuthButton` → `showGoogleSignInDialog`).
  - `"New to KidsCamp? Create an Account"` + `"Have trouble logging in? Get help"`.
- **Signup Page (`SignupScreen`)**:
  - `"Complete your sign up"` header.
  - Fields: `+91` 10-digit `MobileNumberField`, `Create Password*` (6+ chars with visibility toggle), `Full Name*`, `Email (Optional)` (validated if non-empty), `Select Gender:` (`Female` / `Male` chips with checkmark).
  - `CREATE ACCOUNT` CTA + `OR` + `Sign up with Google` + `"Already have an account? Login"`.

### 8.7 Drawers, Coupon Sidebar & Footer
- **`WishlistDrawer`**: Right slide-over drawer (`min(440px, 92vw)`). Empty state `"YOUR WISHLIST IS EMPTY"`, or item cards with image tap → `ProductModal`, remove `×`, price/MRP, and `MOVE TO BAG`.
- **`BagDrawer`**: Right slide-over drawer. Empty state `"Hey, it feels so light!"`, or item cards with `Size:` badge, `-`/`qty`/`+` stepper, line totals, dashed `KIDSCAMP500` coupon apply box (enabled when `totalSale >= 1999`, else shows `"Add ₹X more to unlock ₹500 OFF"`), `PRICE DETAILS` summary (`Total MRP`, `Discount on MRP`, `Coupon Discount (KIDSCAMP500)`, `Platform Fee: FREE`, `Total Amount`), `PLACE ORDER` button, and `"Order Confirmed!"` confirmation view with `CONTINUE SHOPPING`.
- **`CouponSidebar`**:
  - `< 768px`: Bottom-right pill `"UPTO ₹500 OFF"` opening floating gradient panel above it.
  - `>= 768px`: Vertical `44x288` right-edge tab sliding out a `min(576px, screenWidth - 44)` gradient panel.
  - Displays `"AVAIL FLAT ₹500 OFF"`, `"On your first KidsCamp order above ₹1,999"`, dashed tappable `KIDSCAMP500` code (copies to clipboard via `Clipboard.setData` + toast `"Coupon code KIDSCAMP500 copied!"`), and guarantees (`Genuine Products`, `Try & Buy Available`, `Easy 14-Day Returns`).
- **`FooterSection`**:
  - Responsive 4-col (`>= 900px`), 2x2 (`540–899px`), or 1-col (`< 540px`) layout containing `ONLINE SHOPPING` (8 links), `USEFUL LINKS` (7 links), `CUSTOMER POLICIES` (11 links), `EXPERIENCE KIDSCAMP APP ON MOBILE` (Google Play & App Store badges), `KEEP IN TOUCH` (Facebook, Twitter, YouTube, Instagram icons), `100% ORIGINAL` & `Return within 14days` badges.
  - `POPULAR SEARCHES`: All 47 clickable category links separated by `|`.
  - Copyright (`© 2026 www.kidscamp.com. All rights reserved.`), `Registered Office Address` (Embassy Tech Village, Bengaluru – 560103, India; CIN `U72300KA2007PTC041799`; Telephone `080-40011450`), and all 50 `FooterGuideBlock` rich-text sections (`footer_data.dart`).

---

## 9. Complete Catalog, Navigation, Homepage & Footer Data

### 9.1 Categories & All 30 Products (`lib/data/catalog_data.dart`)

| ID | Category | Article | Brand | Product Name | Colour | Price (₹) | MRP (₹) | Discount | Rating | Ratings | Sizes |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `34947504` | `men` | Shirts | Roadster | The Roadster Life Co. Spread Collar Pure Cotton Casual Shirt | Brown | 488 | 1599 | (69% OFF) | 4.3 | 11,367 | 38, 40, 42, 44 |
| `27321362` | `men` | Shirts | MISCHIEF MONKEY | MISCHIEF MONKEY Classic Pure Cotton Casual Shirt | Navy Blue | 668 | 2088 | (68% OFF) | 4.2 | 22,583 | 38, 40, 42, 44, 46 |
| `44834855` | `men` | Shirts | RARE RABBIT | RARE RABBIT Men Casual Shirt | Navy Blue | 1160 | 2699 | (57% OFF) | 4.5 | 2,453 | 36, 38, 40, 42, 44, 46, 48, 50, 52 |
| `31759596` | `men` | Shirts | Snitch | Snitch Men Classic Button-Down Collar Solid Cotton Casual Shirt | Olive | 714 | 2858 | (75% OFF) | 4.3 | 4,056 | 37, 39, 41, 43, 45, 48 |
| `14195386` | `men` | Shirts | Louis Philippe Jeans | Louis Philippe Jeans Men Slim Fit Over Dyed Soft Handfeel Full Sleeve Casual Shirt | Black | 1159 | 1999 | (42% OFF) | 4.4 | 23,537 | 38, 39, 40, 42 |
| `8349555` | `women` | Tunics | Sangria | Sangria Black & Red Embroidered Tunic | Black | 601 | 1999 | (69% OFF) | 4.3 | 2,402 | XS, S, M, L, XL, XXL, 3XL |
| `44252115` | `women` | Kurtis | Sangria | Sangria Ethnic Motifs Embroidered V-Neck Chikankari Chikankari Kurti | Turquoise Blue | 581 | 2999 | (81% OFF) | 4.1 | 498 | S, M, L, XL, XXL |
| `36653402` | `women` | Lehenga Choli | Sangria | Sangria Embroidered Ready to Wear Lehenga & Blouse With Dupatta | Lavender | 1592 | 9299 | (82% OFF) | 4.1 | 751 | S, M, L, XL, XXL |
| `34155577` | `women` | Tunics | KALINI | KALINI Women Embroidered Ethnic Tunic | Beige | 569 | 2279 | (75% OFF) | 4.0 | 882 | S, M, L, XL, XXL, 3XL |
| `25473154` | `women` | Sarees | all about you | all about you Pink Floral Woven Design Zari Detailed Pure Chiffon Saree | Pink | 1050 | 9599 | (89% OFF) | 4.4 | 5,215 | Onesize |
| `40842747` | `kids` | Sandals | mothercare | mothercare Girls Comfort Sandals | Rose Gold | 659 | 1099 | (40% OFF) | 4.4 | 39 | 18-24M, 3Y, 4Y, 5Y |
| `41591442` | `kids` | Flip Flops | max | max Girls Pink Mickey & Friends Striped Sliders | Pink | 379 | 399 | (₹20 OFF) | 4.3 | 130 | 3Y, 3-3.5Y, 3.5-4Y, 4-5Y, 5-5.5Y, 5.5-6Y, 6.5-7Y, 7Y, 7.5Y, 8Y, 9Y |
| `21270486` | `kids` | Innerwear Vests | Jockey | Jockey Boys Pack of 3 Super Combed Cotton Vest-3320 | White | 469 | 469 | — | 4.7 | 3,176 | 9-10Y, 11-12Y |
| `38664946` | `kids` | Sports Shoes | ADIDAS | ADIDAS Kids BOLTER 1.0C Walking Shoes | Navy Blue | 1987 | 2799 | (29% OFF) | 4.7 | 49 | 5.5Y, 5-6Y, 6.5Y, 6-7Y, 7-8Y, 8-9Y, 9-10Y |
| `42996382` | `kids` | Leggings | Pantaloons Junior | Pantaloons Junior Girls Cotton Leggings | Black | 299 | 299 | — | 4.6 | 78 | 8-9Y, 9-10Y, 11-12Y, 13-14Y, 15-16Y |
| `26265572` | `home` | Clocks | Ajanta | Ajanta Black & White Solid Round Analogue Wall Clock | Black | 299 | 499 | (40% OFF) | 4.2 | 2,565 | Onesize |
| `20621010` | `home` | Lunch Box | Milton | Milton Set of 3 Green Executive Lunch Insulated Tiffin Containers 280 ml, 280 ml, 500 ml | Green | 418 | 445 | (Rs. 27 OFF) | 4.4 | 8,338 | Pack |
| `35988368` | `home` | Table Lamps | EarthCraft | EarthCraft Silicone Panda Rechargeable Table Lamp with type-c charging cable | White | 321 | 1399 | (77% OFF) | 4.5 | 2,576 | Onesize |
| `18601686` | `home` | Bedsheets | KLOTTHE | KLOTTHE Blue Printed Fitted 300 TC King Bedsheet with 2 Pillow Covers-250X225 cm | Blue | 666 | 3159 | (79% OFF) | 4.4 | 2,723 | Double King |
| `24890016` | `home` | Bath Towels | MYTRIDENT | MYTRIDENT Navy Blue Solid Pure Cotton 400GSM Super Soft Adult Regular Bath Towel-28x55In | Navy Blue | 263 | 599 | (56% OFF) | 4.4 | 24,476 | L |
| `9747207` | `beauty` | Eyeliner | Maybelline | Maybelline New York Colossal Bold Liner - Black - 3ml | Black | 181 | 319 | ( 43 % OFF) | 4.6 | 93,389 | 2-3 ML |
| `15734046` | `beauty` | Lip Balm | Vaseline | Vaseline Lip Therapy Tins For Moisturised & Soft Lips 17g - Rosy Lips | Pink | 307 | 320 | (4% OFF) | 4.7 | 92,806 | 15-20 ML |
| `31683820` | `beauty` | Body Wash and Shower Gel | Marks & Spencer | Marks & Spencer Orange Shower Gel Removes Impurities - 500 ml | Brown | 899 | 999 | (₹100 OFF) | 4.8 | 15 | 400-500 ML |
| `28379482` | `beauty` | Hair Care Combo | LOreal | LOreal Set of Extraordinary Oil Nourishing Shampoo 340ml + Conditioner 175ml + Serum 30ml | Yellow | 592 | 1078 | ( 45 % OFF) | 4.6 | 4,157 | 400 ML & Above |
| `31857365` | `beauty` | Lipstick | Pilgrim | Pilgrim Set Of 4 Matte Me Up Mini Liquid Lipstick - 4 ml Each - The Pink Sin | Pink | 260 | 745 | (65% OFF) | 4.4 | 11,806 | 4-5 ML |
| `29907967` | `genz` | Jeggings | Marks & Spencer | Marks & Spencer Flared Jeggings | Blue | 1299 | 1999 | (35% OFF) | 4.6 | 101 | 26, 28, 30, 32, 34, 36, 38, 40 |
| `10308613` | `genz` | Jeggings | SASSAFRAS | SASSAFRAS Women Black Slim Fit Solid Treggings | Black | 591 | 1599 | (63% OFF) | 4.3 | 23,003 | 26, 28, 30, 32, 34, 36 |
| `33993526` | `genz` | Shorts | max | max Women Washed Denim Shorts | Blue | 806 | 999 | (19% OFF) | 4.4 | 765 | 26, 28, 30, 32, 34, 36 |
| `21214802` | `genz` | Tights | HRX by Hrithik Roshan | HRX by Hrithik Roshan Women Printed Rapid-Dry Flared Yoga Tights | Black | 702 | 1499 | (53% OFF) | 3.9 | 9,601 | XS, S, M, L, XL, XXL |
| `15253750` | `genz` | Leggings | max | max Women Black Solid Ankle-Length Leggings | Black | 299 | 349 | (14% OFF) | 4.4 | 40,530 | XS, S, M, L, XL, XXL |

### 9.2 Navigation & Homepage Summary
- **Navigation (`lib/data/navigation_data.dart`)**: 7 top-level groups — `Men` (`#EE5F73`), `Women` (`#FB56C1`), `Kids` (`#F26A10`), `Home` (`#F2C210`), `Beauty` (`#0DB7AF`), `Genz` (`#0DB7AF`), and `Studio` (`#FF3F6C`, `isNew: true`) — encompassing `71` `NavSection`s and `339` `NavLink`s across 5-column megamenus.
- **Homepage (`lib/data/homepage_data.dart`)**: 13 top-level sections (`17` total containers, `68` banner tiles across `men`, `women`, `kids`, `home`, `beauty`, `genz`, and `1` `HomepageCarousel` with 4 slides).
- **Footer (`lib/data/footer_data.dart`)**: `47` `PopularSearch` items and `50` `FooterGuideBlock` paragraphs/headings/lists.

---

## 10. Auto-Update System (`kdcupdate` + `UpdateService`)

### 10.1 Flow Overview
1. User runs `kdcupdate` in any terminal.
2. `tool/kdcupdate.mjs` increments `buildNumber` and `version` in `tool/update_manifest.json` (`mandatory: true`), starts a detached HTTP server on `0.0.0.0:4777` (or signals the running server via `POST /api/trigger-update`), and attempts `adb reverse tcp:4777 tcp:4777` for USB-connected Android devices.
3. The running Flutter app polls `GET /api/update.json` every `3 seconds` (and immediately on `AppLifecycleState.resumed`) across platform-appropriate candidate URLs:
   - Custom LAN URL from `SharedPreferences` (`kc_update_server_url`) if set
   - Web / iOS: `http://127.0.0.1:4777`, `http://localhost:4777`
   - Android: `http://127.0.0.1:4777`, `http://10.0.2.2:4777` (Android emulator host)
4. When `mandatory == true && buildNumber > currentBuildNumber`, `KidsCampShell` automatically opens `MandatoryUpdateDialog` (`PopScope(canPop: false)`, `barrierDismissible: false`).
5. User taps **`UPDATE NOW`**:
   - **Instant OTA (`hasNewApk: false`, default `kdcupdate`)**: Verifies update, increments stored `kc_applied_version` & `kc_applied_build`, closes the dialog, shows toast `"Updated to KidsCamp v..."`, and keeps `kc_user`, `kc_bag`, and `kc_wishlist` intact.
   - **Native Android APK Update (`hasNewApk: true` via `kdcupdate --build`)**: Streams `/kidscamp.apk` with live download percentage into temporary cache (`path_provider`) and invokes `MainActivity.kt` `installApk` via `FileProvider` (`Intent.ACTION_VIEW` with `application/vnd.android.package-archive`). Android updates the app in-place with the same `applicationId` and signing key, preserving all `SharedPreferences` data.

### 10.2 `kdcupdate` CLI Options & HTTP Endpoints
- **CLI Flags**:
  - `kdcupdate` — Instant mandatory OTA update (bumps version & starts/notifies server)
  - `kdcupdate --build` — Also updates `pubspec.yaml` version, rebuilds `kidscamp.apk`, sets `hasNewApk: true`, and serves the new APK
  - `kdcupdate --notes "<text>"` — Custom release notes message
  - `kdcupdate --status` — Shows server running status, current manifest, and LAN IPs
  - `kdcupdate --reset` — Resets `tool/update_manifest.json` back to `v1.0.0+1`, `mandatory: false`
  - `kdcupdate --stop` — Shuts down the background update server
- **HTTP Endpoints (`http://0.0.0.0:4777`, CORS `*` enabled)**:
  - `GET /api/update.json` — Returns current update manifest JSON (`Cache-Control: no-store`)
  - `GET /kidscamp.apk` — Streams `kidscamp.apk` with `Content-Length`
  - `POST /api/trigger-update` — Bumps version & sets `mandatory: true` on live server
  - `POST /api/shutdown` — Gracefully stops the server

---

## 11. Platform Configurations (Android, iOS, Web)

### Android
- **`android/app/build.gradle.kts`**:
  - `namespace = "com.kidscamp.kidscamp_app"`, `applicationId = "com.kidscamp.kidscamp_app"`
  - `compileOptions` / `kotlin.jvmTarget`: Java 17
  - `release` buildType: `isMinifyEnabled = true`, `isShrinkResources = true`, ProGuard `proguard-android-optimize.txt` + `proguard-rules.pro`, signed with debug signing config (`signingConfigs.getByName("debug")`)
- **`android/gradle.properties`**: `org.gradle.jvmargs=-Xmx8G ...`, `android.useAndroidX=true`, `kotlin.incremental=false` (prevents Kotlin cross-drive `C:\` pub cache vs `D:\` workspace errors)
- **`android/app/src/main/AndroidManifest.xml`**:
  - `android:label="KidsCamp"`, `android:usesCleartextTraffic="true"`
  - Permissions: `INTERNET`, `ACCESS_NETWORK_STATE`, `REQUEST_INSTALL_PACKAGES`
  - `androidx.core.content.FileProvider` (`authorities="${applicationId}.fileprovider"`, `resource="@xml/file_paths"`)
- **`android/app/src/main/kotlin/com/kidscamp/kidscamp_app/MainActivity.kt`**:
  - `MethodChannel("com.kidscamp.kidscamp_app/updater")` handling `getAppVersion` and `installApk` (checking `canRequestPackageInstalls()` on Android O+ and opening `ACTION_MANAGE_UNKNOWN_APP_SOURCES` if permission is missing)
- **`android/app/proguard-rules.pro`**: Flutter wrapper keep rules + `-dontwarn com.google.android.play.core.**`

### iOS
- **`ios/Runner/Info.plist`**:
  - `CFBundleDisplayName`: `KidsCamp`, `CFBundleName`: `KidsCamp`
  - `NSAppTransportSecurity` → `NSAllowsLocalNetworking`: `true` (allows local update server access on iOS)
  - Supports Portrait & Landscape on iPhone and iPad

### Web
- **`web/`**: Generated via `flutter create --platforms web` (`index.html`, `manifest.json`, icons). Run in Chrome via `flutter run -d chrome`.

---

## 12. Dependencies, Testing & Build Commands

### Direct Dependencies (`pubspec.yaml`)
- `flutter` (SDK)
- `shared_preferences: ^2.5.6` — Local persistence
- `cached_network_image: ^4.1.1` — Cached raster image loading
- `flutter_svg: ^2.5.1` — SVG asset rendering (`StudioWordmark`)
- `http: ^1.6.0` — Update server polling & streamed APK download
- `path_provider: ^2.1.6` — Temporary cache directory for downloaded APK

### Test Suite (`test/widget_test.dart`) — 8/8 Passing
1. `CatalogRepository & KidsCampStore contains all 30 products across 6 categories`
2. `CatalogRepository & KidsCampStore wishlist toggle, bag management, and KIDSCAMP500 coupon threshold`
3. `KidsCampApp Widget Tests (Mobile & Tablet) Home renders on phone viewport and navigates to Category & Bag flow`
4. `KidsCampApp Widget Tests (Mobile & Tablet) Studio lookbook and desktop/tablet layout render without overflow`
5. `KidsCampApp Widget Tests (Mobile & Tablet) Search, filter, and sort work across mobile category view`
6. `KidsCampApp Widget Tests (Mobile & Tablet) Separate Login and Signup pages work with Myntra setup & Google`
7. `KidsCampApp Widget Tests (Mobile & Tablet) ProductModal centers gallery image horizontally on mobile`
8. `KidsCampApp Widget Tests (Mobile & Tablet) Mandatory update popup appears and preserves login, bag, and wishlist after update`

### Common Commands

```powershell
# Run static analyzer
flutter analyze

# Run unit & widget tests
flutter test

# Run in Chrome
flutter run -d chrome

# Rebuild single <20 MB arm64 APK at project root
flutter build apk --release --target-platform android-arm64 --obfuscate --split-debug-info=build/app/outputs/symbols
Move-Item -Force "build\app\outputs\flutter-apk\app-release.apk" "kidscamp.apk"

# Trigger mandatory update in running app
kdcupdate

# Check / reset / stop update server
kdcupdate --status
kdcupdate --reset
kdcupdate --stop
```
