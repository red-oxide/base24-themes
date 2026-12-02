# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# More --colors after these still win, as rg applies them in order.
{ lib, base24, ... }:

{
  apply = theme: _: {
    settings.colors = lib.mkBefore (base24.apps.ripgrep theme);
  };
}
