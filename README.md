# Orbit Eagle

**Orbit Eagle** (`com.sekaiorbit.eagle`) is an Android-first Flutter + Rust control shell where users configure their own service connections and inspect endpoints directly from their device.

- `apps/mobile/` — Flutter UI (Manrope font, light/dark `EagleTheme`, `Connections`, `Add connection`, `Request`/`Result`, `Settings`).
- `core/` — Rust crate (`orbit_eagle_core`) handling HTTP execution and JSON formatting via `flutter_rust_bridge`.
- `docs/` — Architecture notes and design system (`docs/design/SKILL.md`).
- `.github/workflows/ci.yml` — Rust checks, Flutter checks, and `arm64` release APK build.
