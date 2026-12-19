![Flutter CI Demo: one Flutter app, built for Android and iOS in every CI service](docs/social.png)

# Flutter CI demo

[![CI](https://github.com/MobileDevOps/flutter-ci-demo/actions/workflows/ci.yml/badge.svg)](https://github.com/MobileDevOps/flutter-ci-demo/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/github/license/MobileDevOps/flutter-ci-demo)](LICENSE)

Working CI configurations for a Flutter app, ready to copy into your own project. GitHub Actions, GitLab CI/CD and CircleCI all run the same Android build in the same Docker image, so you don't have to install Flutter or the Android SDK in your pipeline. GitHub Actions and CircleCI also build the iOS app.

## How it works

Every Android job starts in a container of [mobiledevops/flutter-sdk-image](https://github.com/MobileDevOps/flutter-sdk-image). The image already contains Flutter, the JDK, the Android SDK and the NDK. The iOS job needs Xcode, so it runs on a macOS machine and installs the same Flutter version there.

```mermaid
flowchart LR
    push([Push]) --> checkout
    push --> sdk
    subgraph image [Container: flutter-sdk-image]
        checkout[Checkout] --> analyze[Analyze] --> test[Tests] --> build[Android build]
    end
    subgraph mac [macOS machine]
        sdk[Checkout and Flutter SDK] --> ios[iOS build]
    end
    build --> apk([APK])
    ios --> app([Runner.app])
```

| Step | Command | Result |
|---|---|---|
| Install packages | `flutter pub get --enforce-lockfile` | Exactly the versions in `pubspec.lock` |
| Analyze | `flutter analyze` | Fails on errors, warnings and lints |
| Test | `flutter test` | Fails if a test fails |
| Android build | `flutter build apk` | `build/app/outputs/flutter-apk/app-release.apk` |
| iOS build | `flutter build ios --release --no-codesign` | `build/ios/iphoneos/Runner.app` |

The APK is signed with the debug key and the iOS app is not signed. Add your own signing before you publish an app.

## CI configurations

| Service | Configuration | Android | iOS |
|---|---|---|---|
| [GitHub Actions](#github-actions) | [.github/workflows/ci.yml](.github/workflows/ci.yml) | ✅ | ✅ |
| [GitLab CI/CD](#gitlab-cicd) | [.gitlab-ci.yml](.gitlab-ci.yml) | ✅ | – |
| [CircleCI](#circleci) | [.circleci/config.yml](.circleci/config.yml) | ✅ | ✅ |

All Android jobs save the APK.

### GitHub Actions

The `container` key runs all steps of the Android job in the image. The iOS job installs Flutter with the [flutter-sdk-action](https://github.com/MobileDevOps/flutter-sdk-action):

```yaml
jobs:
  android:
    runs-on: ubuntu-latest
    container: mobiledevops/flutter-sdk-image:3.50.3
    steps:
      - uses: actions/checkout@v7
      - run: flutter analyze
      - run: flutter test
      - run: flutter build apk

  ios:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v7
      - uses: MobileDevOps/flutter-sdk-action@v1
        with:
          flutter-sdk-version: 3.50.3
      - run: flutter build ios --release --no-codesign
```

The actions in the [complete workflow](.github/workflows/ci.yml):

| Action | What it does |
|---|---|
| `actions/checkout` | Checks out the code |
| `gradle/actions/setup-gradle` | Caches the Gradle dependencies of the Android build |
| `actions/upload-artifact` | Saves the APK |
| `MobileDevOps/flutter-sdk-action` | Installs and caches Flutter in the iOS job |

The Android job has no step that installs Java, Flutter or the Android SDK, because they are in the image. A third job checks that all CI files use the same Flutter version.

### GitLab CI/CD

The `image` key sets the image for all jobs:

```yaml
image: mobiledevops/flutter-sdk-image:3.50.3

release_build:
  script:
    - flutter analyze
    - flutter test
    - flutter build apk
```

See the [pipelines on GitLab](https://gitlab.com/mobiledevops/flutter-ci-demo/pipelines).

### CircleCI

The `docker` executor runs the Android job in the image. The iOS job uses the `macos` executor:

```yaml
jobs:
  android:
    docker:
      - image: mobiledevops/flutter-sdk-image:3.50.3
    steps:
      - checkout
      - run: flutter build apk
```

The [complete configuration](.circleci/config.yml) clones this public repository over HTTPS instead of using `checkout`, so it works without a deploy key.

## Use it in your project

1. Copy the configuration file of your CI service.
2. Set the Flutter version of your project in the image tag and in the iOS job. The [image tags](https://hub.docker.com/r/mobiledevops/flutter-sdk-image/tags) are Flutter versions.
3. Check that the Gradle version in your `android` folder [supports the JDK of the image](https://github.com/MobileDevOps/flutter-sdk-image#choose-the-java-version).
4. Keep the fixed image tag. With `latest`, a new image can change your build.

## Run it on your machine

You only need Docker for the Android build. The [Dockerfile](Dockerfile) uses the same image and runs the same steps as the CI:

```sh
docker build -t flutter-ci-demo .
```

To get the APK in `build/app/outputs/flutter-apk`, mount the project instead:

```sh
docker run --rm -v "$PWD:/home/mobiledevops/app" \
  mobiledevops/flutter-sdk-image:3.50.3 \
  flutter build apk
```

On arm64 machines, Docker has to [emulate x86_64](https://github.com/MobileDevOps/flutter-sdk-image#run-it-on-arm64) for some SDK tools. Docker Desktop does this by default.

## Planned features

- [ ] UI tests
- [ ] Different app configurations (bundle ID)
- [ ] Signing the Android app with different key stores
- [ ] Signing the iOS app with different certificates and provisioning profiles
- [ ] Crash reporting integration
- [ ] Analytics integration
- [ ] Upload to the Google Play Store

## Contributing

Contributions are welcome. Please read the [contributing guide](.github/CONTRIBUTING.md) and the [code of conduct](.github/CODE_OF_CONDUCT.md) first. For help, see [SUPPORT](.github/SUPPORT.md).

## License

[MIT](LICENSE)
