# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  base24,
  theme,
  hex,
  ...
}:

let
  eza = base24.apps.eza theme;
in
{
  colors = eza.filekinds.directory.foreground == hex "base0D" && eza.filekinds.directory.is_bold;
  base24 = eza.users.user_root.foreground == hex "base12";
}
