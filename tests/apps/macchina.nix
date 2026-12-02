# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  base24,
  theme,
  hex,
  ...
}:

let
  macchina = base24.apps.macchina theme;
in
{
  colors = macchina.key_color == hex "base0D" && macchina.separator_color == hex "base03";
  base24 = macchina.custom_ascii.color == hex "base16";
}
