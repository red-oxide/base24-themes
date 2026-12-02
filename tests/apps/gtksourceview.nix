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
  xml = base24.apps.gtksourceview theme;
in
{
  scheme = lib.hasInfix ''<style-scheme id="base24"'' xml && lib.hasSuffix "</style-scheme>\n" xml;
  # Every color is named, so styles can use the base24 ones.
  colors =
    lib.hasInfix ''<color name="base00" value="${hex "base00"}"/>'' xml
    && lib.hasInfix ''<color name="base17" value="${hex "base17"}"/>'' xml;
  styles = lib.hasInfix ''<style foreground="base0B" name="def:string"/>'' xml;
}
