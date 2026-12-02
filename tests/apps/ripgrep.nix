# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  lib,
  base24,
  theme,
  ...
}:

let
  rg = base24.apps.ripgrep theme;
  c = base24.getColors theme;
  rgb =
    name:
    lib.concatMapStringsSep "," (i: toString (lib.fromHexString (builtins.substring i 2 c.${name}))) [
      0
      2
      4
    ];
in
{
  # r,g,b triples with no spaces, as rg wants.
  triples = builtins.elem "path:fg:${rgb "base0E"}" rg && builtins.elem "match:fg:${rgb "base12"}" rg;
}
