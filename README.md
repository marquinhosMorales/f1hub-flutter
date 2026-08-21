# F1 Hub

A cross-platform mobile application built with Flutter for browsing current
Formula 1 information. The app displays drivers, races, and driver and
constructor standings through a bottom navigation bar.

Data is fetched in real time from [F1 API](https://f1api.dev/). The app does
not include a local database: an internet connection is required to load or
refresh information.

## Features

- List of drivers for the current season.
- Race calendar split between upcoming and past races.
- Current driver and constructor standings.
- Manual refresh of each view via pull to refresh.
- Visual states for loading, empty lists, and network errors.
- Light and dark theme based on Material 3.
- Country flags and brand typefaces included as assets.

## Requirements

- Flutter installed and available on the `PATH`.
- Dart SDK compatible with `^3.12.2`.
- Android Studio and an emulator or Android device to run on Android.
- Xcode and macOS to run on iOS.
- Internet connection to query the API.

Verify your local setup with:

```bash
flutter doctor
```

## Installation and running

From the project root:

```bash
flutter pub get
flutter run
```

To select a specific device:

```bash
flutter devices
flutter run -d <device-id>
```

The Android configuration sets `minSdk` to 26. To build a test APK:

```bash
flutter build apk
```

## Useful commands

```bash
# Analyze Dart errors and conventions
flutter analyze

# Run available tests
flutter test

# Format Dart code
dart format lib
```

There are currently no automated tests in the `test/` directory.

## Architecture

The source code is organized by responsibility and feature:

```text
lib/
├── main.dart                         # Entry point and main navigation
├── core/
│   ├── theme/                        # Light and dark themes
│   ├── ui/                           # Shared state components
│   └── utils/                        # Utilities, such as country flags
├── data/
│   ├── models/                       # Models and JSON responses
│   ├── repositories/                 # Data access abstraction
│   ├── services/                     # F1 API HTTP client
│   └── providers.dart                # Global Riverpod providers
└── features/
	├── drivers/                      # Drivers
	├── races/                        # Races
	└── standings/                    # Standings
```

Each feature contains its own screen, view model, and specific widgets.
The data flow is:

```text
Screen -> ViewModel/Riverpod -> F1Repository -> F1ApiService -> F1 API
```

The repository decouples screens from the HTTP client and allows swapping the
data source in tests or future implementations.

## API

The HTTP client uses `https://f1api.dev/api` and queries these resources:

| Information | Endpoint |
| --- | --- |
| Current drivers | `/current/drivers` |
| Current races | `/current` |
| Driver standings | `/current/drivers-championship` |
| Constructor standings | `/current/constructors-championship` |

Connection errors, non-200 HTTP responses, and invalid JSON responses are
converted into `F1ApiException` and displayed in the UI.

## Main dependencies

- `flutter_riverpod`: state management and view models.
- `http`: API requests.
- `intl`: date formatting.
- `flag`: country flag rendering.
- `flutter_launcher_icons`: Android and iOS icon generation.

## Assets and configuration

Application assets are located in `assets/`:

- `assets/icon/`: app icon.
- `assets/fonts/`: `Formula1Display` and `Formula1DisplayWide` typefaces.

Asset, font, and icon configuration is declared in `pubspec.yaml`. Analysis
rules use the configuration recommended by `flutter_lints` via
`analysis_options.yaml`.

## Known limitations

- The app depends on the availability and format of F1 API.
- There is no persistent storage or offline mode.
- The project does not yet contain automated tests.
