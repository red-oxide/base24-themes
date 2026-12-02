# SPDX-FileCopyrightText: 2026 Chris Palmer <chris@red-oxide.org>
# SPDX-License-Identifier: MIT

# nixosModules.plymouth, .gtksourceview and .nixos-icons in a NixOS system:
# the splash theme, style scheme and recolored logo they build.
{ inputs, ... }:

{
  perSystem =
    { pkgs, system, ... }:
    let
      inherit (inputs.nixpkgs) lib;

      config =
        (inputs.nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            inputs.self.nixosModules.plymouth
            inputs.self.nixosModules.gtksourceview
            inputs.self.nixosModules.nixos-icons
            {
              boot.isContainer = true;
              system.stateVersion = "26.05";
              base24 = {
                theme = "harbor-light";
                plymouth.enable = true;
                gtksourceview.enable = true;
                nixosIcons.enable = true;
              };
            }
          ];
        }).config;

      c = inputs.self.lib.base24.getColors inputs.self.lib.base24.themes.harbor-light;
      plymouthTheme = builtins.head config.boot.plymouth.themePackages;
      gtksourceview = lib.findFirst (
        p: (p.name or "") == "base24-gtksourceview"
      ) null config.environment.systemPackages;
      # The system's nixos-icons, with the overlay applied.
      icons =
        (import inputs.nixpkgs {
          inherit system;
          inherit (config.nixpkgs) overlays;
        }).nixos-icons;
    in
    {
      checks.recolors =
        assert config.boot.plymouth.theme == "base24";
        assert gtksourceview != null;
        pkgs.runCommand "base24-recolors-check" { } ''
          theme=${plymouthTheme}/share/plymouth/themes/base24
          test -f $theme/logo.png
          grep -q 'ScriptFile=.*/base24.script' $theme/base24.plymouth
          grep -q SetBackgroundTopColor $theme/base24.script

          for v in 3.0 4 5; do
            grep -q 'id="base24"' ${gtksourceview}/share/gtksourceview-$v/styles/base24.xml
          done

          grep -qi '#${c.base0D}' ${icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg
          ! grep -qi '#4a6baf' ${icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg
          grep -qi '#${c.base05}' ${icons}/share/icons/hicolor/scalable/apps/nix-snowflake-white.svg
          touch $out
        '';
    };
}
