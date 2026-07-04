# iOS 26 Liquid Glass Tab Bar — Flutter

A Flutter demo of the new iOS 26 **Liquid Glass** tab bar. The bar is a *real native* `UITabBar` rendered through the [`cupertino_native`](https://pub.dev/packages/cupertino_native) package — the glass morphing and selection animations come straight from iOS itself, not redrawn in Flutter.

<img src="screenshots/preview.png" width="320" alt="Liquid glass tab bar running on the iOS 26 simulator">

## Features

- **Native `UITabBar`** with the iOS 26 liquid glass effect (`CNTabBar`)
- **SF Symbols** icons via `CNSymbol`
- Page switching synced with `TabController` + `TabBarView` — smooth animation on both tab taps and swipes
- Full Cupertino app shell (`CupertinoApp` + `CupertinoPageScaffold`)
- Graceful fallback to a Flutter `CupertinoTabBar` on non-Apple platforms, so Android still works

## Getting started

```sh
flutter pub get
flutter run
```

Requires iOS 14+ (the liquid glass look appears on iOS 26). On Android the package automatically falls back to a Flutter-drawn tab bar.

## Project structure

```
lib/
├── main.dart
└── src/
    ├── app.dart                 # CupertinoApp + tab definitions (SF Symbol names)
    ├── models/nav_tab.dart      # Tab model (label + SF Symbol name)
    ├── screens/home_screen.dart # TabController + TabBarView + CNTabBar
    └── pages/tab_page.dart      # Demo page content
```

## Credits

Inspired by the YouTube demo from [vdev-youtube/untitled8](https://github.com/vdev-youtube/untitled8).

Feel free to use this in your own projects! 🚀
