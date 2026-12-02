# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  lib,
  base24,
  theme,
  hex,
  ...
}:

let
  fish = base24.apps.fish theme;
  bare = name: lib.removePrefix "#" (hex name);
in
{
  # set_color takes hex without the '#'.
  colors = fish.fish_color_command == bare "base0D" && fish.fish_color_quote == bare "base0B";

  # Flags follow the color, and backgrounds use --background=.
  flags =
    fish.fish_color_valid_path == "${bare "base05"} --underline"
    && fish.fish_pager_color_selected_background == "--background=${bare "base02"}";

  # The bright accents and darker backgrounds are used too.
  base24 =
    fish.fish_color_error == bare "base12"
    && fish.fish_pager_color_secondary_background == "--background=${bare "base10"}";
}
