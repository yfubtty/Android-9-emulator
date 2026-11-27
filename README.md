# Android 9 Emulator

This repository provides a small setup script for creating and starting an Android 9 (API 28) virtual device with the Android SDK Emulator. It does not contain or redistribute Android system images.

## Requirements

- Linux, macOS, or WSL with the Android SDK command-line tools installed
- `sdkmanager`, `avdmanager`, and `emulator` available on `PATH` (or configure the SDK tools on your `PATH`)
- Hardware virtualization enabled and supported by your host

Before running the script for the first time, accept the Android SDK licenses:

```sh
sdkmanager --licenses
```

## Create and start the emulator

```sh
./scripts/android-9-emulator.sh
```

The script installs the Android Emulator, platform tools, and the Google APIs x86_64 Android 9 system image if needed. It then creates an AVD named `Android_9_API_28` and starts it.

To choose a different AVD name, set `ANDROID_AVD_NAME`:

```sh
ANDROID_AVD_NAME=MyAndroid9 ./scripts/android-9-emulator.sh
```

Additional arguments are passed to the emulator, for example:

```sh
./scripts/android-9-emulator.sh -no-snapshot -no-audio
```

The initial system-image download can be large. Emulator performance depends on host virtualization support; if startup fails, check that hardware virtualization is enabled and that your host has a compatible emulator acceleration driver.
