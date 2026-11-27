#!/usr/bin/env bash
set -euo pipefail

AVD_NAME="${ANDROID_AVD_NAME:-Android_9_API_28}"
SYSTEM_IMAGE="system-images;android-28;google_apis;x86_64"

for tool in sdkmanager avdmanager emulator; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "Error: '$tool' was not found on PATH. Install Android SDK command-line tools and configure PATH." >&2
    exit 1
  fi
done

if ! sdkmanager --install "platform-tools" "emulator" "$SYSTEM_IMAGE"; then
  echo "SDK package installation failed. If this is a fresh SDK setup, run 'sdkmanager --licenses' and retry." >&2
  exit 1
fi

if ! avdmanager list avd | grep -Fq "Name: $AVD_NAME"; then
  printf 'no\n' | avdmanager create avd \
    --force \
    --name "$AVD_NAME" \
    --package "$SYSTEM_IMAGE" \
    --device pixel_2
fi

exec emulator -avd "$AVD_NAME" "$@"
