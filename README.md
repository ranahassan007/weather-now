# Weather Now

<p align="center">
  <img src="docs/screenshots/app_icon.png" alt="Weather Now app icon" width="120" />
</p>

<p align="center">
  <strong>Flutter Weather Now</strong> — location permission, Open-Meteo API, JSON parsing, loading and error screens.<br/>
  Built by <strong>RHproductions</strong> · <a href="mailto:ranahassan007@yahoo.com">ranahassan007@yahoo.com</a>
</p>

<p align="center">
  <img src="docs/screenshots/logo.png" alt="Weather Now logo" width="420" />
</p>

---

## Overview

**Weather Now** is an Android practice app made with **Flutter & Dart**. It requests location permission, calls the free **Open-Meteo** weather API, parses JSON into a typed model, and shows dedicated **loading** and **error** screens.

| Feature | Details |
|---|---|
| Location | `geolocator` permission + GPS coordinates |
| API | Open-Meteo current weather (no API key) |
| JSON | Typed `WeatherSnapshot` model |
| UI states | Loading · Ready · Error (+ optional cache) |
| Pages | Weather · Settings · How to use · Benefits · About |
| Branding | Custom app icon, logo, native splash |

---

## Screenshots

### Splash & branding

<p align="center">
  <img src="docs/screenshots/splash.png" alt="Splash screen" width="260" />
</p>

| Logo | App icon |
|:---:|:---:|
| <img src="docs/screenshots/logo.png" alt="Logo" width="260" /> | <img src="docs/screenshots/app_icon.png" alt="App icon" width="160" /> |

---

## Tech stack

Flutter / Dart · Material 3 · `http` · `geolocator` · `shared_preferences` · Open-Meteo

---

## Project structure

```text
lib/
  main.dart
  theme/app_theme.dart
  models/weather_snapshot.dart
  services/weather_service.dart
  services/settings_service.dart
  screens/
    weather_screen.dart
    settings_screen.dart
    how_to_use_screen.dart
    benefits_screen.dart
    about_screen.dart
  widgets/
    app_drawer.dart
    brand_logo.dart
assets/branding/
docs/screenshots/
```

---

## Requirements

- Flutter SDK (stable)
- Android Studio
- Android device or emulator (USB debugging enabled for a physical phone)
- Internet connection for the first live API fetch

---

## Getting started

### 1. Open the project

```bash
cd weather_now
flutter pub get
```

Android Studio → **File → Open** → select the folder with `pubspec.yaml`.

### 2. Run on emulator / phone

```bash
flutter devices
flutter run
```

### 3. If `flutter run` crashes on Windows (DartWorker)

```bash
flutter clean
flutter pub get
flutter build apk --debug
adb devices
adb install -r build/app/outputs/flutter-apk/app-debug.apk
```

### 4. Java / Gradle notes (Windows)

```bash
flutter config --jdk-dir="C:\Program Files\Android\Android Studio\jbr"
```

Configured for Gradle **9.5.0**, AGP **9.3.1**, `android.builtInKotlin=false`, `android.newDsl=false`.

See [`FIX_JAVA_GRADLE.md`](FIX_JAVA_GRADLE.md) and [`RUN_ON_OPPO.md`](RUN_ON_OPPO.md).

---

## How to use the app

1. Allow location when prompted.
2. Wait for the loading screen while GPS + API run.
3. Read temperature, condition, humidity, and wind.
4. If something fails, use Try again (or cached weather).
5. Pull down or tap refresh for a new reading.

---

## Developer

| | |
|---|---|
| Studio | **RHproductions** |
| Email | [ranahassan007@yahoo.com](mailto:ranahassan007@yahoo.com) |
| GitHub | [@ranahassan007](https://github.com/ranahassan007) |

---

## License

This project is provided for learning and portfolio practice.  
You may use and modify it for personal / educational work with credit to **RHproductions**.

---

<p align="center">
  Made with Flutter by <strong>RHproductions</strong>
</p>
