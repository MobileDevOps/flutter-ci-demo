# Changelog

All notable changes to this project will be documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

### Added

- GitHub Actions workflow for Android and iOS
- Static analysis and tests in all Android jobs
- Dockerfile to run the Android build locally
- Project folders for web, Linux, macOS and Windows
- Dependabot configuration, issue forms, support and changelog files

### Changed

- Flutter 3.50.3 with the build image `mobiledevops/flutter-sdk-image:3.50.3`
- App and platform folders from the current Flutter template, renamed to `cidemo`
- iOS build on CircleCI with Xcode 27.3
- CircleCI checks out the code over HTTPS, without a deploy key

### Removed

- Travis CI configuration
