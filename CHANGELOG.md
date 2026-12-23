# Changelog

All notable changes to this project are documented here. Versions follow the release tags.

## [Unreleased]

### Added
- `SECURITY.md`, this changelog, `.gitignore` and a `pre-commit` configuration (gitleaks, ShellCheck).

### Changed
- `sgc-launch-screensaver` runs with `set -uo pipefail`.
- The Arch install test in the release workflow uses an `archlinux` image pinned to a digest.

## [1.1.1] - 2026-11-25

### Added
- Arch Linux package (`.pkg.tar.zst`) next to the `.deb`.
- CI on every pull request: syntax check, ShellCheck, smoke test and a trial build of both packages.
- Dependabot for the GitHub Actions.

## [1.1.0] - 2026-11-07

### Added
- Debian package for the Icenux APT repository (built with nfpm by the release workflow).
- `--version` option.

### Changed
- Repository links point to the Icenux organization.

## [1.0.0] - 2026-09-05

Initial release.

### Added
- Sway port (`swaymsg` instead of `hyprctl`).
- English README with install/uninstall instructions, badges and a screenshot.
- MIT license.

The original Hyprland/Omarchy version is kept under `legacy-hyprland/` for reference.

[Unreleased]: https://github.com/Icenux/arch_SGC_screensaver/compare/1.1.1...HEAD
[1.1.1]: https://github.com/Icenux/arch_SGC_screensaver/compare/1.1.0...1.1.1
[1.1.0]: https://github.com/Icenux/arch_SGC_screensaver/compare/v1.0.0...1.1.0
[1.0.0]: https://github.com/Icenux/arch_SGC_screensaver/releases/tag/v1.0.0
