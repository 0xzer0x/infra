{ config, lib, ... }:

let
  inherit (config.lib.colorscheme) file generated;
in
{
  config = lib.mkIf (generated "rofi") {
    programs.rofi.theme."@theme" = "colorscheme";
    xdg.dataFile."rofi/themes/colorscheme.rasi".source = file "rofi.rasi";
  };
}
