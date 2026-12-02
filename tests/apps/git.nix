# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

{
  base24,
  theme,
  hex,
  ...
}:

let
  git = base24.apps.git theme;
in
{
  colors = git.diff.old == hex "base08" && git.diff.new == hex "base0B";
  attributes = git.diff.meta == "${hex "base0A"} bold";
  base24 = git.status.unmerged == "${hex "base12"} bold";
}
