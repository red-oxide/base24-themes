# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# A GtkSourceView style scheme (styles/base24.xml), as its XML: the editor
# colors of gnome-text-editor, gedit, Builder and other GtkSourceView apps.
# nixosModules.gtksourceview installs it for GtkSourceView 3, 4 and 5.
{
  lib,
  core,
  hex,
  ...
}:

theme:
let
  c = hex theme;
  attrs = lib.concatMapAttrsStringSep " " (n: v: ''${n}="${toString v}"'');
  style = name: a: "  <style ${attrs ({ inherit name; } // a)}/>";
  fg = color: { foreground = color; };
  styles = {
    # Editor chrome
    text = {
      foreground = "base05";
      background = "base00";
    };
    selection = {
      foreground = "base05";
      background = "base02";
    };
    current-line.background = "base01";
    line-numbers = {
      foreground = "base04";
      background = "base10";
    };
    current-line-number = {
      foreground = "base16";
      background = "base01";
    };
    right-margin = {
      foreground = "base03";
      background = "base10";
    };
    cursor = fg "base05";
    secondary-cursor = fg "base04";
    draw-spaces = fg "base02";
    bracket-match = {
      background = "base02";
      bold = true;
    };
    bracket-mismatch = {
      foreground = "base12";
      underline = true;
    };
    search-match = {
      background = "base02";
      underline = true;
    };

    # Syntax
    "def:comment" = fg "base03";
    "def:shebang" = fg "base03";
    "def:doc-comment-element" = fg "base04";
    "def:note" = fg "base13";
    "def:string" = fg "base0B";
    "def:special-char" = fg "base15";
    "def:character" = fg "base09";
    "def:number" = fg "base09";
    "def:boolean" = fg "base09";
    "def:special-constant" = fg "base09";
    "def:identifier" = fg "base08";
    "def:function" = fg "base0D";
    "def:builtin" = fg "base17";
    "def:keyword" = fg "base0E";
    "def:statement" = fg "base0E";
    "def:operator" = fg "base0C";
    "def:type" = fg "base0A";
    "def:preprocessor" = fg "base0C";
    "def:heading" = fg "base16" // {
      bold = true;
    };
    "def:link-text" = fg "base0C";
    "def:emphasis".italic = true;
    "def:strong-emphasis".bold = true;
    "def:inline-code" = fg "base0B";
    "def:insertion" = fg "base14";
    "def:deletion" = fg "base12";
    "def:error" = {
      foreground = "base00";
      background = "base12";
    };
    "def:warning" = fg "base13";
  };
in
lib.concatLines (
  [
    ''<?xml version="1.0" encoding="UTF-8"?>''
    ''<style-scheme id="base24" name="Base24 (${(core.getMeta theme).name})" version="1.0">''
    "  <author>base24-themes</author>"
    "  <description>Colors from base24-themes.</description>"
  ]
  ++ lib.mapAttrsToList (name: value: ''<color name="${name}" value="${value}"/>'') c
  ++ lib.mapAttrsToList style styles
  ++ [ "</style-scheme>" ]
)
