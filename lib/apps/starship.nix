# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# starship.toml settings: a `base24` palette, selected. It has each color by
# its base name (base00–base17), and the ANSI names starship styles use
# ("cyan", "bright_red", ...) mapped to the theme, so a config written with
# those follows the theme in any terminal.
{ hex, ... }:

theme:
let
  c = hex theme;
in
{
  palette = "base24";
  palettes.base24 = c // {
    black = c.base00;
    red = c.base08;
    green = c.base0B;
    yellow = c.base0A;
    blue = c.base0D;
    purple = c.base0E;
    cyan = c.base0C;
    white = c.base05;
    bright_black = c.base03;
    bright_red = c.base12;
    bright_green = c.base14;
    bright_yellow = c.base13;
    bright_blue = c.base16;
    bright_purple = c.base17;
    bright_cyan = c.base15;
    bright_white = c.base07;
  };
}
