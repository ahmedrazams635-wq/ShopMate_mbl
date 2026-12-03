# ShopMate

A polished, offline-first e-commerce shopping app built with **Flutter** and
**Dart**, developed as a portfolio project (Project 52).

ShopMate implements a complete shopping flow — browse, search, wishlist,
cart, checkout, and order tracking — entirely on-device, with no backend,
no authentication, and no remote images. Every "photo" in the catalog is a
deterministic colored tile + icon generated from the product's own data, so
the app runs fully offline out of the box.

## Features

- **Home / Catalog** — product grid with category chips, ratings, and prices.
- **Product Details** — full description, size/color pickers, quantity
  stepper, add-to-cart and wishlist actions, stock status.
- **Search & Discovery** — live text search, category and price-range
  filters, and sort by price or rating.
- **Shopping Cart** — add/remove items, adjust quantities, free-shipping
  progress nudge, subtotal/shipping/total breakdown.
- **Wishlist** — save and remove favorite products, synced live with the
  catalog.
- **Checkout** — shipping/contact form with field validation, order summary,
  and a simulated payment confirmation (no real payment processor).
- **Orders** — local order history with a 4-step simulated status tracker
  (Placed → Processing → Shipped → Delivered).
- **Settings** — light / dark / system theme, with basic app info.
- Empty states, confirmation dialogs, and success/error feedback throughout.

The catalog ships with **24 sample products** across 6 categories
(Footwear, Apparel, Electronics, Home & Kitchen, Accessories, Sports &
Outdoors).

## Architecture

```
lib/
  models/      Plain Dart data classes (Product, CartItem, Order, ...)
  services/    Repositories + a KeyValueStore abstraction over
               shared_preferences (with an in-memory fake for tests)
  state/       ChangeNotifier providers (cart, wishlist, orders, products,
               theme) wired through a single InheritedWidget (AppScope)
  screens/     One file per top-level screen
  widgets/     Reusable UI pieces (product card, rating stars, empty
               state, quantity selector, price summary, ...)
  utils/       Pure, framework-agnostic business logic (catalog search/
               filter/sort, cart math, currency formatting) plus the
               Material 3 theme definition
  data/        The bundled sample product catalog
```

**State management** is deliberately built on Flutter's own
`ChangeNotifier` + `InheritedWidget` + `ListenableBuilder`/`AnimatedBuilder`,
rather than a third-party state package — this keeps the dependency list
minimal (`shared_preferences` is the only non-default runtime package) while
still giving each screen fine-grained, listenable state.

**Persistence** is handled through a `KeyValueStore` interface with two
implementations: `SharedPreferencesStore` for the real app and
`InMemoryStore` for tests, so repository and provider logic can be unit
tested without a platform channel.

## Getting Started

```bash
flutter pub get
flutter run
```

Requires Flutter 3.3+ (Dart 3.3+) with Material 3. No API keys, backend, or
network access are required — the app is fully self-contained.

### Running checks

```bash
dart format .
flutter analyze
flutter test
```

## Testing

The `test/` directory covers:

- `test/unit/` — catalog search/filter/sort, cart quantity & total math,
  wishlist operations, checkout field validation, order creation &
  status-advance logic, and the JSON persistence layer (77 cases across
  8 files).
- `test/widget/` — an app boot smoke test plus widget tests for the
  product card, empty state, and quantity selector (9 cases across 4
  files).

## Screenshots

_Add screenshots here after running the app on a device or emulator:_

- `screenshots/home.png` — catalog grid
- `screenshots/product_details.png` — product detail screen
- `screenshots/cart.png` — shopping cart
- `screenshots/checkout.png` — checkout form
- `screenshots/orders.png` — order history & tracking

## Notes

- No real backend, authentication, or payment integration — checkout is a
  simulated confirmation flow, by design.
- Cart, wishlist, and orders persist locally on-device via
  `shared_preferences` and are not synced anywhere else.
