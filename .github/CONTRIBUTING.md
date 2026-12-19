# Contributing to Flutter CI demo

Thank you for your interest in contributing! Please follow the [code of conduct](CODE_OF_CONDUCT.md).

## Development setup

1. Fork and clone the repository
2. Create a branch: `git checkout -b feat/my-feature`
3. Run the same checks as the Android CI job. You only need Docker:

   ```sh
   docker build -t flutter-ci-demo .
   ```

   With a local Flutter SDK, you can also run `flutter analyze`, `flutter test` and `flutter build apk`. The iOS build needs a Mac with Xcode: `flutter build ios --release --no-codesign`.

## Update Flutter

The Flutter version is the tag of `mobiledevops/flutter-sdk-image`, and the iOS jobs install the same version. It is in `Dockerfile`, `.github/workflows/ci.yml`, `.gitlab-ci.yml`, `.circleci/config.yml` and `README.md`. Dependabot only updates the `Dockerfile`, so change the other files in the same pull request. The CI fails if the versions differ.

The versions of Gradle, the Android Gradle Plugin and Kotlin in `android` come from the template of the Flutter version. To see the current template, run `flutter create` in an empty folder.

## Pull requests

1. Make sure the Docker build passes
2. Add your change to `CHANGELOG.md` under `[Unreleased]`
3. Open a pull request against `master` with a descriptive title

Use [Conventional Commits](https://www.conventionalcommits.org) for commit messages, for example `feat:`, `fix:`, `docs:` or `chore:`.
