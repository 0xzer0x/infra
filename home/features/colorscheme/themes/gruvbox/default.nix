{
  config,
  lib,
  pkgs,
  ...
}:

with lib;
let
  cfg = config.features.colorscheme;
in
{
  config = mkIf (cfg.active == "gruvbox") {
    features.colorscheme = {
      # NOTE: gruvbox dark, medium contrast (https://github.com/morhetz/gruvbox)
      palette = {
        accent = "#83a598";
        selection = "#504945";
        muted = "#665c54";
        background = "#282828";
        dark_background = "#1d2021";
        darker_background = "#1d2021";
        lighter_background = "#3c3836";
        foreground = "#ebdbb2";
        dark_foreground = "#928374";
        light_foreground = "#d5c4a1";
        bright_foreground = "#fbf1c7";
        red = "#fb4934";
        orange = "#fe8019";
        yellow = "#fabd2f";
        green = "#b8bb26";
        cyan = "#8ec07c";
        blue = "#83a598";
        magenta = "#d3869b";
        purple = "#d3869b";
        bright_red = "#fb4934";
        bright_yellow = "#fabd2f";
        bright_green = "#b8bb26";
        bright_cyan = "#8ec07c";
        bright_blue = "#83a598";
        bright_magenta = "#d3869b";
      };

      files = {
        "vesktop.css" = pkgs.fetchurl {
          url = "https://github.com/shvedes/discord-gruvbox/raw/refs/heads/main/gruvbox-dark.theme.css";
          hash = "sha256-80N1jUUwoAGA34U1KQtUZBwsX7mYO6NG4G7wm7UFNx0=";
        };
      };

      apps = {
        pi = "gruvbox-dark";
        posting = "gruvbox";
      };

      gtksourceview = {
        file = ./gtksourceview.xml;
        id = "gruvbox-dark";
      };

      wallpaper = ./wallpaper.jpg;
    };

    # NOTE: Apps shipping their own gruvbox theme
    programs = {
      bat.config.theme = "gruvbox-dark";
      btop.settings.color_theme = "gruvbox_dark";
      kitty.themeFile = "gruvbox-dark";
      ghostty.settings.theme = "Gruvbox Dark";

      k9s = {
        skins.gruvbox-dark = "${pkgs.k9s.src}/skins/gruvbox-dark.yaml";
        settings.k9s.ui.skin = "gruvbox-dark";
      };

      yazi = {
        theme.flavor = {
          dark = "gruvbox-dark";
          light = "gruvbox-dark";
        };
        flavors.gruvbox-dark = pkgs.fetchFromGitHub {
          owner = "bennyyip";
          repo = "gruvbox-dark.yazi";
          rev = "71b03f6a382188a37e76d9e0b94332ee7146ea9c";
          hash = "sha256-ctGclLIOVQIXSM+8RJL43hEx1C7ecxAgjPs7BzZHo4A=";
        };
      };
    };

    xdg.configFile."eza/theme.yml".source = pkgs.fetchurl {
      url = "https://github.com/eza-community/eza-themes/raw/21184b55bfe34e8473c8160f9de0c03e4f76857f/themes/gruvbox-dark.yml";
      hash = "sha256-6vxzSQw2mq8oh0Es1LYmbbavuN0LFOg4Ch6u1G9dv4w=";
    };
  };
}
