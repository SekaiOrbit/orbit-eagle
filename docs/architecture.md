# Orbit Eagle Architecture

Orbit Eagle separates UI from core logic:

- **Flutter (`apps/mobile/`)**: Handles themes (`EagleTheme` `ThemeExtension` with System/Light/Dark), navigation (`FloatingNav`), and screens (`Connections`, `Settings`).
- **Rust (`core/`)**: `orbit_eagle_core` crate compiled to `arm64-v8a` (`liborbit_eagle_core.so`) and bridged to Dart with `flutter_rust_bridge` (`2.13.0`).
- **Security**: No hardcoded URLs, relays, or secrets. User tokens and connections stay on-device when added in later phases.
