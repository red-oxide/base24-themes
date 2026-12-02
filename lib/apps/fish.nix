# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# fish's color variables (fish_color_*, fish_pager_color_*), as
# { name = "value"; }: each value is what follows `set -g name`, so flags
# like --bold and --background= come after the color. Colors are hex without
# the '#', as set_color takes them.
{ core, ... }:

theme:
let
  c = core.getColors theme;
in
{
  fish_color_normal = c.base05;
  fish_color_command = c.base0D;
  fish_color_keyword = c.base0E;
  fish_color_quote = c.base0B;
  fish_color_redirection = c.base0C;
  fish_color_end = c.base0E;
  fish_color_error = c.base12;
  fish_color_param = c.base05;
  fish_color_option = c.base09;
  fish_color_valid_path = "${c.base05} --underline";
  fish_color_comment = c.base03;
  fish_color_operator = c.base0C;
  fish_color_escape = c.base15;
  fish_color_autosuggestion = c.base04;
  fish_color_selection = "${c.base05} --background=${c.base02}";
  fish_color_search_match = "--background=${c.base02}";
  fish_color_history_current = "${c.base16} --bold";
  fish_color_cancel = c.base08;
  fish_color_cwd = c.base0B;
  fish_color_cwd_root = c.base08;
  fish_color_user = c.base14;
  fish_color_host = c.base0D;
  fish_color_host_remote = c.base0A;
  fish_color_status = c.base08;

  fish_pager_color_prefix = "${c.base16} --bold";
  fish_pager_color_completion = c.base05;
  fish_pager_color_description = c.base04;
  fish_pager_color_progress = "${c.base00} --background=${c.base0C}";
  fish_pager_color_selected_background = "--background=${c.base02}";
  fish_pager_color_secondary_background = "--background=${c.base10}";
}
