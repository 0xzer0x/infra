{
  config,
  lib,
  pkgs,
  ...
}:

with lib;
let
  cfg = config.features.desktop.waybar;
in
{
  options.features.desktop.waybar.enable = mkEnableOption "Enable Waybar extended configuration";

  imports = [
    ./builtins.nix
    ./custom.nix
  ];

  config = mkIf cfg.enable {
    xdg.configFile."waybar/scripts" = {
      source = ./scripts;
      recursive = true;
    };

    home.packages = with pkgs; [
      networkmanagerapplet
      libappindicator
    ];

    programs.waybar = {
      enable = true;
      systemd.enable = true;
      # NOTE: Palette roles prepended as @role colors
      style = config.lib.colorscheme.cssColors + builtins.readFile ./style.css;
      settings.hyprland-statusbar = {
        layer = "top";
        height = 25;
        spacing = 4;
        modules-left = [
          "hyprland/workspaces"
          "hyprland/submap"
          "custom/record-status"
          "hyprland/window"
        ];
      };
    };
  };
}
