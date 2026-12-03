<!--
SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
SPDX-License-Identifier: MIT
-->

# Changelog

All notable changes to twinight (formerly base24-themes) are recorded here. The
format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

Versions are CalVer, `YY.MINOR.PATCH`: the major number is the two-digit year.
Routine flake input updates and formatting commits are left out.

## Unreleased

### Added

- An icon, `assets/icon.svg` (and a 512 px PNG): a baseball half in shadow, like
  the moon at dusk, under CC BY-SA 4.0 like the red-oxide logo.

### Changed

- Renamed from base24-themes to twinight: the repo is now
  `github:red-oxide/twinight` (GitHub redirects the old URL). The Base24 names
  in the code, `lib.base24` and the `base24.*` options, are unchanged; only the
  flake input's name and URL change.

### Added

- Application colors: `lib.base24.apps` gives kitty, Helix, zathura, mpv, yazi
  and niri color settings using all 24 colors (base10/base11 for chrome,
  base12–base17 for bright accents), and `wrapperModules.<app>` applies them to
  a nix-wrapper-modules wrapper with a `base24.theme` option. Each program is
  its own file (`lib/apps/<app>.nix`, `wrappers/<app>.nix`), and `wrappers/` can
  be imported without flakes like `lib/`.

- GTK and Qt apps: `nixosModules.toolkits` with `base24.gtk.enable` (an
  adw-gtk3-based theme for GTK 3 and GTK 4, and libadwaita's CSS variables) and
  `base24.qt.enable` (qt5ct/qt6ct with Fusion and the theme's palette), plus
  optional `base24.toolkits.{iconTheme,font,monospaceFont,cursorTheme}`. The
  colors are also in `lib.base24.apps.gtk` and `lib.base24.apps.qtct`.

- The repo is [REUSE](https://reuse.software)-compliant: SPDX headers on every
  file, license texts under `LICENSES/`, and a `reuse` flake check.

### Changed

- Pins are managed with [tack](https://github.com/manic-systems/tack) instead of
  flake inputs: `.tack/pins.toml` replaces `flake.lock`, a daily workflow runs
  `tack update`, and the dev shell has tack. The flake has no inputs any more,
  so drop any `inputs.base24-themes.inputs.*.follows` (Nix warns about them).

- The [gallery](./docs/gallery.md) shows two cards per row at full size (392px,
  up from 260px), so each dark theme sits beside its light variant.

## [26.0.0] - 2026-11-22

The first tagged release. Pin it with `github:red-oxide/twinight/v26.0.0`.
Changes before it are listed by date.

### 2026-11-22

#### Changed

- Trademarked names are gone from the themes, docs and the code sample on the
  previews and gallery cards. Birdland's colors are unchanged; only their labels
  are renamed (for example "bird orange" and "ballpark seat green").

#### Added

- Eight more bundled themes, four pairs of a dark theme and its `-light`
  counterpart: [Spangled](./docs/spangled.md) (Frederick: fireworks over a
  night-sky navy), [Eastern Shore](./docs/eastern-shore.md) (black, silver and
  orange with shore colors), [Blue Crab](./docs/blue-crab.md) (Chesapeake Bay
  teal, orange and Maryland flag colors) and [Harbor](./docs/harbor.md)
  (Norfolk: battleship gray, sea foam and tidal green).
- [Red Oxide](./docs/red-oxide.md) and Red Oxide Light, in the colors of the
  red-oxide logo: oxide red and dark oxide on rusted steel and plate white.
- Every theme except Birdland is tested to reach 4.5:1 on `base01` as well.
- `luminance` and `contrastRatio`: WCAG 2 relative luminance and contrast ratio,
  in pure Nix (sRGB is linearized with a lookup table, since Nix has no `pow`).
- Tests that every bundled theme's accents (`base08` to `base0F`) reach 4.5:1 on
  `base00`, and Birdland Light's on `base01` too, as their pages claim. The
  depth-order test uses real luminance instead of an ungamma-corrected sum.
- The module is exported as `homeModules.{base24,default}`, the name newer
  flakes use. `homeManagerModules` is kept as an alias.

### 2026-11-08

#### Added

- [Birdland Light](./docs/birdland-light.md) theme: a cream background, charcoal
  text, and the Birdland accents deepened to reach 4.5:1 contrast on `base00`
  and `base01`.

#### Fixed

- SVG previews pick swatch label ink from whichever of `base00` and `base07` is
  the dark end, so labels are readable on light themes.

### 2026-11-07

#### Added

- Tinted-theming-style [gallery](./docs/gallery.md) cards: `toCardSvg`,
  `lib.base24.cards`, and the gallery page generated as `lib.base24.gallery`.
- Checks that the cards and gallery are up to date, and that every bundled theme
  has a docs page and a gallery entry.
- justfile.

#### Changed

- README split into [usage](./docs/usage.md), [Birdland](./docs/birdland.md) and
  [gallery](./docs/gallery.md) pages.

### 2026-10-25

#### Added

- `toJson`, `getMeta` and `toSvg` (palette and syntax sample previews).
- Module exported as `nixosModules.{base24,default}` and
  `homeManagerModules.{base24,default}`, with `theme` as an enum of bundled
  themes and `customTheme` as `attrsOf str`.
- Test suites for core, formats, themes and the module, and a CI workflow
  running `nix flake check`.
- README.

#### Changed

- **Breaking:** the top-level `themes` output moves to `lib.base24.themes`, with
  previews at `lib.base24.previews`.
- The library lives in `lib/` as pure Nix (needs only nixpkgs' `lib`, works
  without flakes), split into core, themes and one file per format.
- `toYaml` emits the tinted-theming scheme format. Colors are lowercased,
  `variant` is validated, and errors show the offending values.
- Birdland is tuned to its team palette: `base08` is bird orange (`#df4601`),
  every accent reaches 4.5:1 contrast on `base00`, and bright variants are
  lighter than normals.

#### Fixed

- The exported module failed to evaluate; it is now a plain function using the
  library directly.
- Birdland's `base10` and `base11` are darker than `base00`, as Base24 requires.
- License in the README corrected to MIT, matching `LICENSE`.

### 2026-10-24

#### Changed

- **Breaking:** the Camden theme is renamed Birdland.

### 2026-10-18

#### Added

- `toQml` and more library functions, with tests.

#### Changed

- Themes are defined in Nix instead of YAML.

### 2026-10-12 to 2026-10-17

#### Changed

- Formatting moved to [devfmt](https://github.com/red-oxide/devfmt).
- Flake inputs are updated by a scheduled workflow.

### 2026-09-28 to 2026-09-29

- Initial commit, released under the MIT license.

[26.0.0]: https://github.com/red-oxide/twinight/releases/tag/v26.0.0
