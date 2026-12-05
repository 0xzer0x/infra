{ config, lib, ... }:

let
  inherit (config.lib.colorscheme) palette hex generated;
in
{
  config = lib.mkIf (generated "swaylock") {
    programs.swaylock.settings =
      lib.mapAttrs (_: hex) (
        with palette;
        {
          color = background;
          bs-hl-color = orange;
          key-hl-color = green;
          caps-lock-bs-hl-color = orange;
          caps-lock-key-hl-color = green;
          inside-color = background;
          inside-clear-color = background;
          inside-caps-lock-color = background;
          inside-ver-color = background;
          inside-wrong-color = background;
          layout-bg-color = background;
          layout-text-color = foreground;
          line-color = background;
          line-clear-color = background;
          line-caps-lock-color = background;
          line-ver-color = background;
          line-wrong-color = background;
          ring-color = lighter_background;
          ring-clear-color = yellow;
          ring-caps-lock-color = orange;
          ring-ver-color = accent;
          ring-wrong-color = red;
          text-color = foreground;
          text-clear-color = foreground;
          text-caps-lock-color = foreground;
          text-ver-color = foreground;
          text-wrong-color = foreground;
        }
      )
      // {
        layout-border-color = "00000000";
        separator-color = "00000000";
      };
  };
}
