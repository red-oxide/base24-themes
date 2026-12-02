# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# eza's theme.yml, for EZA_CONFIG_DIR. File kinds follow LS_COLORS' usual
# hues (directories blue, executables green, links cyan); the long view's
# columns step through the accents so each reads apart from its neighbors.
{ hex, ... }:

theme:
let
  c = hex theme;
  fg = color: { foreground = color; };
  bold = color: {
    foreground = color;
    is_bold = true;
  };
in
{
  colourful = true;

  filekinds = {
    normal = fg c.base05;
    directory = bold c.base0D;
    symlink = fg c.base0C;
    pipe = fg c.base0A;
    block_device = bold c.base0A;
    char_device = bold c.base0A;
    socket = bold c.base0E;
    special = fg c.base0A;
    executable = bold c.base0B;
    mount_point = bold c.base16;
  };

  perms = {
    user_read = bold c.base0A;
    user_write = bold c.base08;
    user_execute_file = bold c.base0B;
    user_execute_other = bold c.base0B;
    group_read = fg c.base0A;
    group_write = fg c.base08;
    group_execute = fg c.base0B;
    other_read = fg c.base0A;
    other_write = fg c.base08;
    other_execute = fg c.base0B;
    special_user_file = fg c.base0E;
    special_other = fg c.base0E;
    attribute = fg c.base04;
  };

  size = {
    number_byte = fg c.base05;
    number_kilo = fg c.base0B;
    number_mega = fg c.base0A;
    number_giga = fg c.base09;
    number_huge = bold c.base12;
    unit_byte = fg c.base04;
    unit_kilo = fg c.base04;
    unit_mega = fg c.base04;
    unit_giga = fg c.base04;
    unit_huge = fg c.base04;
    major = fg c.base0C;
    minor = fg c.base0C;
  };

  users = {
    user_you = fg c.base0A;
    user_root = bold c.base12;
    user_other = fg c.base0E;
    group_yours = fg c.base0A;
    group_other = fg c.base0E;
    group_root = bold c.base12;
  };

  links = {
    normal = fg c.base0C;
    multi_link_file = bold c.base15;
  };

  git = {
    new = fg c.base0B;
    modified = fg c.base0A;
    deleted = fg c.base08;
    renamed = fg c.base0C;
    typechange = fg c.base0E;
    ignored = fg c.base03;
    conflicted = bold c.base12;
  };

  git_repo = {
    branch_main = fg c.base0B;
    branch_other = fg c.base0E;
    git_clean = fg c.base0B;
    git_dirty = fg c.base0A;
  };

  file_type = {
    image = fg c.base0E;
    video = fg c.base17;
    music = fg c.base0C;
    lossless = fg c.base15;
    crypto = fg c.base12;
    document = fg c.base05;
    compressed = fg c.base09;
    temp = fg c.base03;
    compiled = fg c.base04;
    build = bold c.base13;
    source = fg c.base16;
  };

  punctuation = fg c.base03;
  date = fg c.base0D;
  inode = fg c.base04;
  blocks = fg c.base04;
  header = {
    foreground = c.base05;
    is_underline = true;
  };
  octal = fg c.base0E;
  flags = fg c.base0E;
  symlink_path = fg c.base0C;
  control_char = fg c.base08;
  broken_symlink = fg c.base12;
  broken_path_overlay = {
    is_underline = true;
  };
}
