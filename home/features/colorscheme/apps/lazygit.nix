{ config, lib, ... }:

let
  inherit (config.lib.colorscheme) palette generated;
in
{
  config = lib.mkIf (generated "lazygit") {
    programs.lazygit.settings.gui.theme = with palette; {
      activeBorderColor = [
        accent
        "bold"
      ];
      inactiveBorderColor = [ dark_foreground ];
      optionsTextColor = [ blue ];
      selectedLineBgColor = [ lighter_background ];
      cherryPickedCommitBgColor = [ selection ];
      cherryPickedCommitFgColor = [ accent ];
      unstagedChangesColor = [ red ];
      defaultFgColor = [ foreground ];
      searchingActiveBorderColor = [ yellow ];
    };
  };
}
