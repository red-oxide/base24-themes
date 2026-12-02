# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# NixOS modules for what sits outside apps' own settings, each colored by the
# selected theme (`base24.theme`, from nixosModules.base24, which each
# imports):
#
#   nixosModules.plymouth       base24.plymouth.enable: a boot splash with
#                               the theme's background and a turning logo
#   nixosModules.gtksourceview  base24.gtksourceview.enable: the `base24`
#                               style scheme for GtkSourceView 3, 4 and 5
#   nixosModules.nixos-icons    base24.nixosIcons.enable: the NixOS
#                               snowflake (nixos-icons) in the theme's blues
#                               and cyans, wherever it's shown (the splash's
#                               default logo included)
{ config, ... }:

let
  base24 = config.flake.lib.base24;
  base = config.flake.nixosModules.base24;

  keyed = name: module: {
    key = "base24-themes#${name}";
    imports = [
      base
      module
    ];
  };

  colorsOf = config: base24.getColors config.lib.base24.selected;

  plymouth =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.base24.plymouth;
      c = colorsOf config;
      channel = hex: i: lib.fromHexString (builtins.substring i 2 hex) / 255.0;
      rgb =
        name:
        lib.concatMapStringsSep ", " (i: toString (channel c.${name} i)) [
          0
          2
          4
        ];
      script = pkgs.writeText "base24.script" (
        import ./_plymouth-script.nix {
          inherit rgb;
          inherit (cfg) animated;
        }
      );
      theme = pkgs.runCommand "base24-plymouth" { nativeBuildInputs = [ pkgs.imagemagick ]; } ''
        dir=$out/share/plymouth/themes/base24
        mkdir -p $dir
        # A transparent border so the corners aren't cut off as it turns.
        magick ${cfg.logo} -background none -bordercolor none \
          ${lib.optionalString cfg.animated "-border 42%"} $dir/logo.png
        cp ${script} $dir/base24.script
        cat > $dir/base24.plymouth <<EOF
        [Plymouth Theme]
        Name=base24
        Description=The boot splash in the base24-themes colors
        ModuleName=script

        [script]
        ImageDir=$dir
        ScriptFile=$dir/base24.script
        EOF
      '';
    in
    {
      options.base24.plymouth = {
        enable = lib.mkEnableOption "the base24 Plymouth theme";
        logo = lib.mkOption {
          type = lib.types.either lib.types.path lib.types.package;
          default = "${pkgs.nixos-icons}/share/icons/hicolor/256x256/apps/nix-snowflake.png";
          defaultText = lib.literalMD "the NixOS snowflake";
          description = "Image in the middle of the splash.";
        };
        animated = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = "Turn the logo while booting. Turn off for a logo that doesn't look right rotated.";
        };
      };

      config = lib.mkIf cfg.enable {
        boot.plymouth = {
          enable = true;
          theme = "base24";
          themePackages = [ theme ];
        };
      };
    };

  gtksourceview =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      versions = [
        "3.0"
        "4"
        "5"
      ];
      style = pkgs.writeText "base24.xml" (base24.apps.gtksourceview config.lib.base24.selected);
      dir = v: "/share/gtksourceview-${v}/styles";
    in
    {
      options.base24.gtksourceview.enable = lib.mkEnableOption "the base24 GtkSourceView style scheme";

      config = lib.mkIf config.base24.gtksourceview.enable {
        environment = {
          systemPackages = [
            (pkgs.runCommand "base24-gtksourceview" { } (
              lib.concatMapStrings (v: ''
                mkdir -p $out${dir v}
                ln -s ${style} $out${dir v}/base24.xml
              '') versions
            ))
          ];
          pathsToLink = map dir versions;
        };
      };
    };

  nixosIcons =
    { config, lib, ... }:
    let
      c = colorsOf config;
      # nixos-icons' own colors and what each becomes: the white logo's
      # white, and the colored logo's cyans and blues, light to dark.
      swaps = {
        "nix-snowflake-white.svg"."#ffffff" = c.base05;
        "nix-snowflake-colours.svg" = {
          "#7ebae4" = c.base15;
          "#7eb1dd" = c.base0C;
          "#699ad7" = c.base0C;
          "#5277c3" = c.base16;
          "#4a6baf" = c.base0D;
          "#415e9a" = c.base0D;
        };
      };
      sed = lib.concatMapAttrsStringSep "\n" (
        file: colors:
        "sed -i ${
          lib.concatMapAttrsStringSep " " (from: to: "-e 's/${from}/#${to}/gI'") colors
        } ../logo/${file}"
      ) swaps;
    in
    {
      options.base24.nixosIcons.enable = lib.mkEnableOption "the NixOS logo in the base24 colors";

      config = lib.mkIf config.base24.nixosIcons.enable {
        nixpkgs.overlays = [
          (_: prev: {
            nixos-icons = prev.nixos-icons.overrideAttrs (old: {
              # Recolor the SVGs the PNGs are rendered from, in ../logo: the
              # build runs in icons/, and only that dir is made writable.
              postPatch = (old.postPatch or "") + "\nchmod -R u+w ../logo\n" + sed + "\n";
            });
          })
        ];
      };
    };
in
{
  flake.nixosModules = {
    plymouth = keyed "plymouth" plymouth;
    gtksourceview = keyed "gtksourceview" gtksourceview;
    nixos-icons = keyed "nixos-icons" nixosIcons;
  };
}
