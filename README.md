This file provides guidance to WARP (warp.dev) when working with code in this repository.
``

Project: Flutter Book Reader

Overview
- Flutter application that paginates and renders a long-form text (Alice in Wonderland) with adjustable typography, theme (light/dark/sepia), and page transition styles (slide/curl/fade).
- State management: Riverpod (ProviderScope at app root). Settings are stored in a StateNotifier; book content is loaded via a FutureProvider.
- Platforms present: web, Windows, macOS, Linux (no Android directory in this repo snapshot).

Commands
- Install dependencies
  - powershell
    flutter --version
    flutter pub get

- Run the app
  - List devices: powershell
    flutter devices
  - Windows desktop: powershell
    flutter run -d windows
  - Web (Chrome): powershell
    flutter run -d chrome
  - macOS desktop (on macOS): powershell
    flutter run -d macos
  - Linux desktop (on Linux): powershell
    flutter run -d linux

- Build
  - Windows release: powershell
    flutter build windows
  - Web release: powershell
    flutter build web
  - macOS release (on macOS): powershell
    flutter build macos
  - Linux release (on Linux): powershell
    flutter build linux

- Lint and format
  - Analyze: powershell
    flutter analyze
  - Format all Dart files: powershell
    dart format .
  - CI-friendly format check (non-destructive): powershell
    dart format --set-exit-if-changed .

- Tests
  - Run all tests: powershell
    flutter test
  - Run a single test file: powershell
    flutter test path\to\test_file_test.dart
  - Run tests matching a name (regex): powershell
    flutter test --name "pattern"
  - Run tests matching a plain substring: powershell
    flutter test --plain-name "substring"

Architecture and data flow
- Entry point: lib/main.dart
  - Ensures Flutter binding, sets immersive UI, injects Riverpod ProviderScope, builds MaterialApp.
  - Theme is derived from current ReaderSettings via AppTheme.themeFor; home is ReaderPage.

- Core
  - core/types/reader_enums.dart: Enumerations for ReaderThemeMode and TransitionStyle.
  - core/theme/app_theme.dart: Centralized theme factory. Generates ThemeData presets for light, dark, and sepia. Uses Google Fonts (Lora/Merriweather) and Material 3.
  - core/pagination/text_paginator.dart: Stateless utility that splits a large string into page-sized chunks based on TextPainter measurement. Uses a binary search per page to find the largest substring that fits given size and style, accumulating pages until EOF.

- Features: reader
  - Domain
    - domain/models/reader_settings.dart: Equatable settings model (fontSize, lineHeight, fontFamily, theme, transition) with copyWith; defaults tailored for comfortable reading.
    - domain/repositories/content_repository.dart: Abstraction to load book text (async string).
  - Data
    - data/content_repository_impl.dart: AssetContentRepository loads the text from pub assets (assets/texts/alice_in_wonderland.txt) via rootBundle.
  - Presentation
    - presentation/providers/settings_provider.dart: SettingsNotifier (StateNotifier<ReaderSettings>) exposes setters; settingsProvider provides current settings.
    - presentation/providers/content_provider.dart: contentRepositoryProvider wires AssetContentRepository; bookTextProvider loads the book text asynchronously.
    - presentation/pages/reader_page.dart: ConsumerStatefulWidget that…
      - Watches ReaderSettings and book text.
      - Uses LayoutBuilder to paginate text per current constraints and computed TextStyle.
      - Chooses a transition widget based on TransitionStyle and wires onPageChanged.
    - presentation/widgets/settings_sheet.dart: Bottom sheet with controls for font family, font size, line height, theme selector (SegmentedButton), and transition selector.
    - presentation/widgets/transitions/
      - slide_reader.dart: PageView-based slide between pages; text is justified and padded.
      - fade_reader.dart: Tap left/right to fade between pages with AnimatedSwitcher.
      - curl_reader.dart: CustomPainter-driven, lightweight page curl approximation with drag interaction and fold highlights/shadows.

Key assets and configuration
- pubspec.yaml
  - Dart SDK constraint: ^3.9.2.
  - Dependencies: flutter_riverpod, google_fonts, shared_preferences, equatable.
  - Assets: assets/texts/alice_in_wonderland.txt (required for the reader to load content).
- analysis_options.yaml includes package:flutter_lints/flutter.yaml (default Flutter lint set).

Development tips specific to this codebase
- When adjusting pagination feel, tweak TextPaginator parameters (padding/lineHeight) or computed TextStyle in ReaderPage._styleFrom.
- Font family values in ReaderSettings are keys mapped to GoogleFonts in ReaderPage (e.g., 'lora', 'merriweather', 'libre_baskerville', 'noto_serif').
- Transition behavior is fully encapsulated in their respective widgets; you can add new transitions by implementing a widget that accepts pages, initialPage, textStyle, and onPageChanged, then extending TransitionStyle and the switch in ReaderPage.
