# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  base24,
  theme,
  hex,
  ...
}:

let
  starship = base24.apps.starship theme;
  p = starship.palettes.base24;
in
{
  selected = starship.palette == "base24";

  # Every base name, so styles can say "base0D".
  names = builtins.length (builtins.attrNames p) == 24 + 16 && p.base0D == hex "base0D";

  # The ANSI names follow the theme, the bright ones base24's accents.
  ansi = p.cyan == hex "base0C" && p.bright_red == hex "base12" && p.bright_white == hex "base07";
}
