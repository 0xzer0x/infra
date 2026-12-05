{ config, lib, ... }:

let
  inherit (config.lib.colorscheme) palette hex generated;
in
{
  config = lib.mkIf (generated "imv") {
    programs.imv.settings.options = with palette; {
      background = hex background;
      overlay_text_color = hex foreground;
      overlay_background_color = hex darker_background;
    };
  };
}
