# Flutter Liquid Glass Bottom Bar

A Flutter demo of an iOS-inspired glass navigation bar with an animated selection effect and a light, dark, and system theme switcher.

## Preview

<img src="screenshots/home.png" width="300" alt="Liquid glass navigation bar over a colorful background">

## Features

- Glass-style bottom navigation with press and drag animations
- Theme menu with System, Light, and Dark options
- Edge-to-edge layout with a bundled background image that works offline
- Customizable navigation colors, blur, refraction, and animation settings

The Home, Chat, and Settings items demonstrate selection behavior. The demo does not include separate screens for each item.

## Requirements

- Flutter SDK with Dart `>=3.14.4 <4.0.0`, as specified in `pubspec.yaml`

## Run locally

From the project directory, run

```sh
flutter pub get
flutter run
```

Choose a connected device or emulator if Flutter prompts you.

## Project layout

```text
lib/main.dart             Navigation demo and glass style settings
lib/theme_switcher.dart   Theme menu and glass surface widget
assets/images/            Bundled background image
screenshots/              README preview
```

## Customize

Edit the `AppGlassNavigationStyle` settings in `lib/main.dart` to adjust the bar's appearance and motion. Replace `assets/images/background.jpg` to use a different background, keeping its path in sync with `pubspec.yaml` and `lib/main.dart`.
