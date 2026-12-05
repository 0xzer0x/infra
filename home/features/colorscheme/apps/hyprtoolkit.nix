{ config, lib, ... }:

let
  inherit (config.lib.colorscheme) palette hex generated;
in
{
  config = lib.mkIf (generated "hyprtoolkit" && config.features.desktop.hyprland.enable) {
    # NOTE: Theme for hyprland-share-picker
    programs.hyprtoolkit = {
      settings = lib.mapAttrs (_: color: "0xFF${hex color}") (
        with palette;
        {
          inherit accent;
          background = darker_background;
          base = background;
          text = foreground;
          alternate_base = dark_background;
          bright_text = bright_foreground;
          accent_secondary = accent;
        }
      );
    };
  };
}
