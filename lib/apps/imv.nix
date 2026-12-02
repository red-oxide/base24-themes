# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# imv's [options] colors, as hex without the '#' (imv's own format). The
# overlay sits on a darker background so its text reads over any image.
{ core, ... }:

theme:
let
  c = core.getColors theme;
in
{
  options = {
    background = c.base00;
    overlay_text_color = c.base05;
    overlay_background_color = c.base10;
  };
}
