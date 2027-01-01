# Orbit Eagle

Base structure for **Orbit Eagle** (`com.sekaiorbit.eagle`): a Flutter Android UI paired with a Rust core via `flutter_rust_bridge`.

- `apps/mobile/` — Flutter Android app (light/dark theme tokens, Manrope font, `Connections` and `Settings` screens, floating navigation).
- `core/` — Rust crate (`orbit_eagle_core`) exposing `core_version` over `flutter_rust_bridge`.
- `docs/` — Architecture notes and design system (`docs/design/SKILL.md`).
- `.github/workflows/ci.yml` — Rust checks, Flutter checks, and `arm64` debug APK build.
