{ config, lib, ... }:

let
  inherit (config.lib.colorscheme) file generated;
in
{
  config = lib.mkIf (generated "fish") {
    xdg.configFile."fish/themes/colorscheme.theme".source = file "fish.theme";
    programs.fish.shellInit = ''
      fish_config theme choose colorscheme
    '';
  };
}
