{ config, lib, ... }:

let
  inherit (config.lib.colorscheme) palette generated;
in
{
  config = lib.mkIf (generated "starship") {
    # NOTE: Color names used by the starship module styles
    programs.starship.settings = {
      palette = "colorscheme";
      palettes.colorscheme = with palette; {
        inherit
          red
          yellow
          green
          blue
          ;
        peach = orange;
        teal = cyan;
        sapphire = bright_blue;
        mauve = purple;
        maroon = bright_red;
      };
    };
  };
}
