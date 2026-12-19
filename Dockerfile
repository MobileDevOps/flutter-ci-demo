FROM mobiledevops/flutter-sdk-image:3.50.3

COPY . .

RUN flutter pub get --enforce-lockfile \
    && flutter analyze \
    && flutter test \
    && flutter build apk
