# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# At default priority, so another palette can still be picked.
{ lib, base24, ... }:

{
  apply = theme: _: {
    settings = lib.mapAttrs (_: lib.mkDefault) (base24.apps.starship theme);
  };
}
