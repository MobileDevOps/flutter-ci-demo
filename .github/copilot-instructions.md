# Copilot Instructions

## Project overview

Flutter app that shows how to build Flutter apps in different CI services. Android builds use the Docker image `mobiledevops/flutter-sdk-image`, iOS builds run on macOS. The CI configurations are the product, the app is only the thing they build.

## Tech stack

- Flutter and Dart, Material
- Android: Gradle with Kotlin DSL
- iOS: Xcode project from the Flutter template

## Conventions

- Keep the app and the platform folders close to the template of `flutter create`
- All Android jobs run the same steps: `flutter pub get --enforce-lockfile`, `flutter analyze`, `flutter test`, `flutter build apk`
- Use a fixed Flutter version, never `latest` or `stable`, and the same version in the Dockerfile, all CI files and the README
- The CI builds Android and iOS only, not web, Linux, macOS or Windows

## Testing

- Widget tests in `test`
- Run all Android checks with: `docker build -t flutter-ci-demo .`
