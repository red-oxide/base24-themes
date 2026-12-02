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
  bat = base24.apps.bat theme;
  global = (builtins.head bat.settings).settings;
  scope = s: (lib.findFirst (r: r.scope or "" == s) { } bat.settings).settings or { };
in
{
  global = global.background == hex "base00" && global.foreground == hex "base05";
  scopes = (scope "string").foreground or null == hex "base0B";
  base24 = (scope "markup.deleted").foreground or null == hex "base12";

  # It becomes a plist bat can load.
  plist = lib.hasInfix "<key>scope</key>" (lib.generators.toPlist { escape = true; } bat);
}
