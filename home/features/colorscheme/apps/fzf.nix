{ config, lib, ... }:

let
  inherit (config.lib.colorscheme) palette generated;
in
{
  config = lib.mkIf (generated "fzf") {
    programs.fzf.colors = with palette; {
      bg = background;
      "bg+" = lighter_background;
      fg = foreground;
      "fg+" = bright_foreground;
      hl = red;
      "hl+" = red;
      header = red;
      info = purple;
      prompt = purple;
      pointer = orange;
      spinner = orange;
      marker = bright_blue;
      selected-bg = selection;
      border = dark_foreground;
      label = foreground;
    };
  };
}
