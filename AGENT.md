# Expenz Flutter App - Agent Guide

## Commands
- **Build**: `flutter build apk` / `flutter build ios`
- **Run**: `flutter run`
- **Test**: `flutter test` (all tests) / `flutter test test/widget_test.dart` (single test)
- **Lint**: `flutter analyze`
- **Format**: `dart format .`
- **Dependencies**: `flutter pub get`

## Architecture
- **Structure**: Standard Flutter app with MaterialApp design
- **Key Folders**: `/lib/screens/` (UI screens), `/lib/models/` (data models), `/lib/constants/` (colors, constants)
- **Main Entry**: `/lib/main.dart` with MyApp root widget
- **Assets**: Images in `/assets/images/`, icons in `/assets/app_icons/`, Inter font family
- **Current Features**: Onboarding screen with PageView navigation

## Code Style
- **Imports**: Flutter imports first, then package imports, then relative imports
- **Naming**: PascalCase for classes, camelCase for variables/methods, k-prefix for constants
- **Constructor**: Use `super.key` for widget constructors
- **Colors**: Defined as const Color constants in `/lib/constants/colors.dart` with k-prefix
- **Linting**: Uses `package:flutter_lints/flutter.yaml` rules
- **Spacing**: Follow Flutter/Dart formatting conventions
