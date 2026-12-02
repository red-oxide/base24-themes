# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# Adds the theme as themes/base24.tmTheme and selects it, at default
# priority so another theme can still be picked. The wrapper bakes bat's
# cache at build time, so it works without `bat cache --build`.
{ lib, base24, ... }:

{
  apply = theme: _: {
    themes."base24.tmTheme" = builtins.toFile "base24.tmTheme" (
      lib.generators.toPlist { escape = true; } (base24.apps.bat theme)
    );
    settings.theme = lib.mkDefault "base24";
  };
}
