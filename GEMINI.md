# Gemini Code Assistant Context

## Project Overview

This is a Flutter project named "Pokecard Dex". Based on the description, it's an application designed to display an infinite list of Pokémon TCG (Trading Card Game) cards.

The project is structured with a multi-flavor setup for `development`, `staging`, and `production` environments, allowing for different configurations for each stage of development.

State management is handled using the BLoC (Business Logic Component) pattern, as indicated by the inclusion of `bloc` and `flutter_bloc` packages. This promotes a separation of concerns between UI and business logic.

The project is configured for internationalization and localization, with support for English and Spanish.

## Building and Running

### Prerequisites

- Flutter SDK is installed.
- Project dependencies are installed by running: `flutter pub get`

### Running the App

The application can be run in one of three flavors:

-   **Development:**
    ```sh
    flutter run --flavor development --target lib/main_development.dart
    ```

-   **Staging:**
    ```sh
    flutter run --flavor staging --target lib/main_staging.dart
    ```

-   **Production:**
    ```sh
    flutter run --flavor production --target lib/main_production.dart
    ```

### Running Tests

Unit and widget tests can be executed with the following command:

```sh
very_good test --coverage --test-randomize-ordering-seed random
```

Coverage reports can be generated and viewed using `lcov`.

## Development Conventions

### Code Style and Analysis

The project uses `very_good_analysis` for static analysis to enforce a consistent code style. The configuration is in `analysis_options.yaml`.

### State Management

The BLoC pattern is the standard for state management. New features should follow this pattern, separating business logic into Blocs or Cubits and using the `flutter_bloc` package to provide them to the UI.

### Internationalization (i18n)

The project uses `flutter_localizations` for i18n.

-   Localization strings are stored in `.arb` files in `lib/l10n/arb`.
-   `app_en.arb` is the template file.
-   To add new strings, edit `app_en.arb` and then add translations to other language files (e.g., `app_es.arb`).
-   Run `flutter gen-l10n` to generate the necessary Dart localization files.

### Continuous Integration

The project uses GitHub Actions for CI. The workflow is defined in `.github/workflows/main.yaml` and includes jobs for semantic pull request checks, building the Flutter app, and spell checking.
