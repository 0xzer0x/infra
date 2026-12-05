{ config, lib, ... }:

let
  inherit (config.lib.colorscheme) file generated;
  inherit (config.features.colorscheme) files;
in
{
  # NOTE: Discord theme shipped by the colorscheme, Discord's styles change too often for a palette template
  config = lib.mkIf (generated "vesktop" && files ? "vesktop.css") {
    programs.vesktop.vencord = {
      themes.colorscheme = file "vesktop.css";
      settings.enabledThemes = [ "colorscheme.css" ];
    };
  };
}
