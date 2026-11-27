# Timpla Coffee

Timpla Coffee is a Flutter café menu for Mobile Programming Lab 02. It shows eight locally stored products and opens a detail page for each item. Use the moon or sun icon to switch between light and dark mode.

## Run the app

Use the Flutter SDK and Chrome. The project was built with Flutter 3.50.1.

```sh
flutter pub get
flutter run -d chrome
```

The project also includes an Android target for use with an Android device or emulator.

## Layout choices

The catalog uses `LayoutBuilder` to measure the width available inside the page. Below 600 logical pixels it uses a `ListView.builder` so the product names and prices have room beside their thumbnails. From 600 to below 840 logical pixels it uses a two-column `GridView.builder`. At 840 and above it uses three columns so cards stay readable without stretching across the screen. The detail page scrolls to keep the description accessible on smaller screens and at larger text sizes.

## Screenshots

| Layout | Screenshot |
| --- | --- |
| List | [01-list.png](screenshots/01-list.png) |
| Two-column grid | [02-two-column-grid.png](screenshots/02-two-column-grid.png) |
| Three-column grid | [03-three-column-grid.png](screenshots/03-three-column-grid.png) |
| Product details | [04-product-detail.png](screenshots/04-product-detail.png) |
| Dark mode | [05-dark-mode.png](screenshots/05-dark-mode.png) |

## Asset credits

The product photos are from Pexels and used under the [Pexels license](https://www.pexels.com/license/).

| Menu item | Photo source |
| --- | --- |
| Cappuccino | [Pexels](https://www.pexels.com/photo/7593823/) |
| Spanish Iced Latte | [Pexels](https://www.pexels.com/photo/34046809/) |
| Butter Croissant | [Pexels](https://www.pexels.com/photo/4109459/) |
| Iced Matcha Latte | [Pexels](https://www.pexels.com/photo/35852545/) |
| Double Espresso | [Pexels](https://www.pexels.com/photo/20884081/) |
| Chocolate Chip Cookie | [Pexels](https://www.pexels.com/photo/11154963/) |
| Caffè Latte | [Pexels](https://www.pexels.com/photo/4823589/) |
| Chocolate Brownie | [Pexels](https://www.pexels.com/photo/3259585/) |

[Fraunces](https://github.com/google/fonts/tree/main/ofl/fraunces) is distributed under the [SIL Open Font License](assets/fonts/OFL.txt).
