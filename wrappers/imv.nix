# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# Each color at default priority, so single ones can be changed.
{ lib, base24, ... }:

{
  apply = theme: _: {
    settings = lib.mapAttrsRecursive (_: lib.mkDefault) (base24.apps.imv theme);
  };
}
