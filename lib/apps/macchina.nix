# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# A macchina theme's colors (themes/<name>.toml), in hex. The layout (spacing,
# box, bar, keys, ...) is left to the caller, as theme fields left out keep
# macchina's defaults. There's no wrapper module: nix-wrapper-modules has no
# macchina wrapper to set.
{ hex, ... }:

theme:
let
  c = hex theme;
in
{
  key_color = c.base0D;
  separator_color = c.base03;
  # The ASCII art in base24's bright blue, so it stands apart from the keys.
  custom_ascii.color = c.base16;
}
