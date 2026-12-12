{
  inputs,
  config,
  lib,
  pkgs,
  ...
}:

with lib;
let
  cfg = config.features.colorscheme;
  inherit (config.catppuccin) flavor accent;
  colors = mapAttrs (
    _: color: color.hex
  ) (importJSON "${config.catppuccin.sources.palette}/palette.json").${flavor}.colors;
in
{
  imports = [ inputs.catppuccin.homeModules.catppuccin ];

  config = mkIf (cfg.active == "catppuccin") {
    catppuccin = {
      enable = true;
      autoEnable = true;
      accent = "blue";
      flavor = "mocha";
      hyprtoolkit.enable = true;
      k9s.transparent = true;
      # NOTE: Styled from the palette or managed externally
      gtk.icon.enable = false;
      hyprland.enable = false;
      waybar.enable = false;
      kvantum.enable = false;
      mpv.enable = false;
      nvim.enable = false;
      tmux.enable = false;
    };

    features.colorscheme = {
      palette = with colors; {
        inherit
          red
          yellow
          green
          blue
          ;
        accent = blue;
        selection = surface1;
        muted = surface2;
        background = base;
        dark_background = mantle;
        darker_background = crust;
        lighter_background = surface0;
        foreground = text;
        dark_foreground = overlay0;
        light_foreground = subtext1;
        bright_foreground = text;
        orange = peach;
        cyan = teal;
        magenta = pink;
        purple = mauve;
        bright_red = maroon;
        bright_yellow = yellow;
        bright_green = green;
        bright_cyan = sky;
        bright_blue = lavender;
        bright_magenta = pink;
      };

      # NOTE: Themed by the catppuccin modules
      native = [
        "fzf"
        "lazygit"
        "starship"
        "fish"
        "dunst"
        "swaylock"
        "zathura"
        "imv"
        "rofi"
        "hyprtoolkit"
        "newsboat"
      ];

      files = {
        "qtct.conf" = "${pkgs.catppuccin-qt5ct}/share/qt5ct/colors/catppuccin-${flavor}-${accent}.conf";
        "kdeglobals.colors" = "${
          pkgs.catppuccin-kde.override {
            flavour = [ flavor ];
            accents = [ accent ];
          }
        }/share/color-schemes/Catppuccin${toSentenceCase flavor}${toSentenceCase accent}.colors";
        # NOTE: Custom Zen browser CSS
        "zen/userContent.css" = ./zen/userContent.css;
        "zen/userChrome.css" = ./zen/userChrome.css;
      };

      apps = {
        pi = "catppuccin-${flavor}";
        posting = "catppuccin-${flavor}";
      };

      icons = {
        package = pkgs.catppuccin-papirus-folders.override { inherit flavor accent; };
        name = "Papirus-Dark";
      };

      gtksourceview = {
        file = ./gtksourceview.xml;
        id = "catppuccin-mocha-blue";
      };

      wallpaper = ./wallpaper.png;
    };
  };
}
