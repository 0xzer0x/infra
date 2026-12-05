{ lib, pkgs, ... }:

with lib;
{
  imports = [
    ./lib.nix
    ./apps
    ./themes/catppuccin
    ./themes/gruvbox
  ];

  options.features.colorscheme = {
    active = mkOption {
      type = types.enum [
        "catppuccin"
        "gruvbox"
      ];
      description = "Colorscheme to use";
      default = "catppuccin";
    };

    palette = mkOption {
      type = types.attrsOf types.str;
      description = ''
        Semantic color roles (hex with '#') of the active colorscheme, set by its theme module:
        accent, selection, muted, background, dark_background, darker_background,
        lighter_background, foreground, dark_foreground, light_foreground, bright_foreground,
        red, orange, yellow, green, cyan, blue, magenta, purple and bright_{red,yellow,green,cyan,blue,magenta}.
      '';
    };

    native = mkOption {
      type = types.listOf types.str;
      default = [ ];
      description = "Apps the active colorscheme themes natively, generated configs skip these";
    };

    files = mkOption {
      type = types.attrsOf types.path;
      default = { };
      description = "Theme-shipped files that replace the matching ./templates file";
    };

    apps = mkOption {
      type = types.attrsOf types.str;
      default = { };
      description = "Built-in theme names for apps that ship their own themes";
    };

    icons = {
      package = mkOption {
        type = types.package;
        default = pkgs.papirus-icon-theme;
        description = "Icon theme package, themes may override it";
      };
      name = mkOption {
        type = types.str;
        default = "Papirus-Dark";
        description = "Icon theme name";
      };
    };

    wallpaper = mkOption {
      type = types.path;
      default = ./wallpaper.png;
      description = "Wallpaper image (PNG), themes may override it";
    };

    gtksourceview = {
      file = mkOption { type = types.path; };
      id = mkOption { type = types.str; };
    };
  };
}
