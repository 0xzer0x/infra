{ config, lib, ... }:

let
  inherit (config.lib.colorscheme) palette generated;
in
{
  config = lib.mkIf (generated "dunst") {
    services.dunst.settings = with palette; {
      global = {
        frame_color = accent;
        highlight = accent;
      };
      urgency_low = { inherit background foreground; };
      urgency_normal = { inherit background foreground; };
      urgency_critical = {
        inherit background foreground;
        frame_color = orange;
      };
    };
  };
}
