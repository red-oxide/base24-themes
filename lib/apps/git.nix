# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# git's color.* settings, for gitconfig. Colors are "#rrggbb", with
# attributes after them.
{ hex, ... }:

theme:
let
  c = hex theme;
in
{
  diff = {
    meta = "${c.base0A} bold";
    frag = c.base0E;
    func = c.base0D;
    context = c.base05;
    old = c.base08;
    new = c.base0B;
    commit = c.base0A;
    whitespace = "${c.base12} reverse";
    oldMoved = c.base17;
    newMoved = c.base15;
  };
  status = {
    header = c.base04;
    branch = "${c.base0D} bold";
    localBranch = c.base0D;
    remoteBranch = c.base0E;
    nobranch = "${c.base08} bold";
    added = c.base0B;
    changed = c.base0A;
    untracked = c.base08;
    unmerged = "${c.base12} bold";
  };
  branch = {
    current = "${c.base0B} bold";
    local = c.base05;
    remote = c.base0E;
    upstream = c.base0C;
    plain = c.base05;
  };
  decorate = {
    HEAD = "${c.base15} bold";
    branch = "${c.base14} bold";
    remoteBranch = "${c.base17} bold";
    tag = "${c.base13} bold";
    stash = c.base09;
    grafted = c.base0D;
  };
  grep = {
    filename = c.base0E;
    lineNumber = c.base0B;
    column = c.base0C;
    match = "${c.base12} bold";
    separator = c.base03;
    function = c.base0D;
  };
  interactive = {
    prompt = "${c.base16} bold";
    header = c.base0A;
    help = c.base04;
    error = "${c.base12} bold";
  };
}
