# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# ripgrep's --colors values (one per flag, for its config file). Colors are
# r,g,b triples, the form rg takes for 24-bit color.
{ lib, core, ... }:

theme:
let
  rgb =
    name:
    let
      c = core.getColor theme name;
      channel = i: toString (lib.fromHexString (builtins.substring i 2 c));
    in
    "${channel 0},${channel 2},${channel 4}";
in
[
  "path:fg:${rgb "base0E"}"
  "line:fg:${rgb "base0B"}"
  "column:fg:${rgb "base0C"}"
  "match:fg:${rgb "base12"}"
  "match:style:bold"
]
