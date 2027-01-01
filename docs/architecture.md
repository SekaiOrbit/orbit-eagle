# Orbit Eagle Architecture

Orbit Eagle separates UI from core networking and storage:

- **Flutter (`apps/mobile/`)**: `EagleTheme` (`ThemeExtension` with System/Light/Dark), `FloatingNav` / `NavigationRail`, and Version 1 screens (`Connections`, `Add connection`, `Request` + `Result`, `Settings`).
- **On-Device Storage (`lib/storage/`)**: Connection metadata and theme preference in `SharedPreferences`; user-entered tokens encrypted on-device via `FlutterSecureStorage` (Android Keystore).
- **Rust (`core/`)**: `orbit_eagle_core` crate compiled to `arm64-v8a` (`liborbit_eagle_core.so`), exposing `core_version` and `execute_request` (`ureq` + `serde_json`) over `flutter_rust_bridge` (`2.13.0`).
- **Security**: No hardcoded URLs, relays, analytics, or secrets. All endpoints and tokens are entered by the user on-device.
