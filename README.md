# Flutter Layouts 02 — Grocery App UI

A **hobby project** for practising Flutter layouts, reusable widgets, theming
with shared constants, and screen navigation. It is a learning playground, not
a production app.

## Screens

- **Home** — delivery address, search field, category cards and sale cards.
- **Categories** — promo banner, category grid, numbered list and ratings.
- **Product Details** — product info, price list, total and payment button.

Navigation:

- The cart icon on Home opens **Categories**.
- The location pin on Home opens **Product Details**.
- The back arrow on either secondary screen returns to **Home**.

## Screenshots

Screenshots live in the [`screenshots/`](screenshots) folder. Place your images
there and update the links below if you rename or add captures.

| Home | Categories | Product Details |
| :---: | :---: | :---: |
| ![Home screen](screenshots/image.png) | ![Categories screen](screenshots/image%20copy.png) | ![Product details screen](screenshots/image%20copy%203.png) |

Additional capture:

![Additional screen](screenshots/image%20copy%202.png)

## Getting started

```bash
flutter pub get
flutter run
```

Run the checks with:

```bash
flutter analyze
flutter test
```

## Project structure

```text
lib/
  constants/
    app_strings.dart          # Shared copy
    theme/app_colors.dart     # All colors
    theme/app_fonts.dart      # All text styles
  screens/                    # Home, Categories, ProductDetails
  widgets/                    # Reusable cards, buttons, sections, price list
```

## Resources

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)
- [Flutter documentation](https://docs.flutter.dev/)
