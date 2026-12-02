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
  imv = (base24.apps.imv theme).options;
  bare = name: lib.removePrefix "#" (hex name);
in
{
  # imv takes hex without the '#'.
  colors = imv.background == bare "base00" && imv.overlay_text_color == bare "base05";
  base24 = imv.overlay_background_color == bare "base10";
}
