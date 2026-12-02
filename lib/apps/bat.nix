# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# A TextMate theme (.tmTheme) for bat, as the attrset lib.generators.toPlist
# turns into one: global colors first, then a scope -> color rule each.
{ hex, ... }:

theme:
let
  c = hex theme;
  rule = name: scope: settings: { inherit name scope settings; };
  fg = color: { foreground = color; };
in
{
  name = "Base24";
  settings = [
    {
      settings = {
        background = c.base00;
        foreground = c.base05;
        caret = c.base05;
        lineHighlight = c.base01;
        selection = c.base02;
        invisibles = c.base03;
        gutter = c.base10;
        gutterForeground = c.base04;
      };
    }
    (rule "Comments" "comment, punctuation.definition.comment" (fg c.base03))
    (rule "Strings" "string" (fg c.base0B))
    (rule "Escapes" "constant.character.escape, string.regexp" (fg c.base15))
    (rule "Numbers" "constant.numeric" (fg c.base09))
    (rule "Constants" "constant.language, constant.character, constant.other, support.constant" (
      fg c.base09
    ))
    (rule "Variables" "variable, support.variable" (fg c.base08))
    (rule "Parameters" "variable.parameter" (fg c.base09))
    (rule "Keywords" "keyword, storage, storage.type" (fg c.base0E))
    (rule "Operators" "keyword.operator, punctuation.separator" (fg c.base0C))
    (rule "Types" "entity.name.class, entity.name.type, support.type, support.class" (fg c.base0A))
    (rule "Inherited classes" "entity.other.inherited-class" (fg c.base0B))
    (rule "Functions" "entity.name.function, meta.function-call, support.function" (fg c.base0D))
    (rule "Built-ins" "support.function.builtin, variable.language" (fg c.base17))
    (rule "Tags" "entity.name.tag" (fg c.base08))
    (rule "Attributes" "entity.other.attribute-name" (fg c.base09))
    (rule "Headings" "markup.heading, entity.name.section" (
      fg c.base16
      // {
        fontStyle = "bold";
      }
    ))
    (rule "Bold" "markup.bold" (
      fg c.base0A
      // {
        fontStyle = "bold";
      }
    ))
    (rule "Italic" "markup.italic" (
      fg c.base0E
      // {
        fontStyle = "italic";
      }
    ))
    (rule "Links" "markup.underline.link, string.other.link" (fg c.base0C))
    (rule "Quotes and code" "markup.quote, markup.raw" (fg c.base0B))
    (rule "Inserted" "markup.inserted" (fg c.base14))
    (rule "Deleted" "markup.deleted" (fg c.base12))
    (rule "Changed" "markup.changed" (fg c.base13))
    (rule "Diff headers" "meta.diff.header, meta.diff.range, meta.separator" (fg c.base0D))
    (rule "Invalid" "invalid" {
      foreground = c.base00;
      background = c.base12;
    })
  ];
}
