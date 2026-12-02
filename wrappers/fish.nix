# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# Sets the colors globally at the end of the config, so they win over
# universal variables left behind by fish_config or an earlier theme.
{ lib, base24, ... }:

{
  apply = theme: _: {
    configFile.content = lib.mkAfter (
      lib.concatLines (
        lib.mapAttrsToList (name: value: "set -g ${name} ${value}") (base24.apps.fish theme)
      )
    );
  };
}
