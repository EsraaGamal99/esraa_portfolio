
#!/bin/bash

set -e

FLUTTER_VERSION="3.47.4"

echo "Downloading Flutter SDK..."

curl -fL \
  "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz" \
  -o flutter.tar.xz

echo "Extracting Flutter SDK..."

tar -xf flutter.tar.xz

export PATH="$PWD/flutter/bin:$PATH"

echo "Flutter version:"
flutter --version

echo "Getting dependencies..."
flutter pub get
dart run build_runner build --delete-conflicting-outputs

echo "Building Flutter Web..."
flutter build web --release

echo "Build completed successfully!"
