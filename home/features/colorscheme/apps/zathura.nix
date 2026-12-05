{ config, lib, ... }:

let
  inherit (config.lib.colorscheme) palette generated;
in
{
  config = lib.mkIf (generated "zathura") {
    programs.zathura.options = with palette; {
      default-bg = background;
      default-fg = foreground;
      statusbar-bg = lighter_background;
      statusbar-fg = foreground;
      inputbar-bg = background;
      inputbar-fg = foreground;
      notification-bg = background;
      notification-fg = foreground;
      notification-error-bg = background;
      notification-error-fg = red;
      notification-warning-bg = background;
      notification-warning-fg = yellow;
      completion-bg = lighter_background;
      completion-fg = foreground;
      completion-group-bg = lighter_background;
      completion-group-fg = accent;
      completion-highlight-bg = selection;
      completion-highlight-fg = foreground;
      highlight-color = selection;
      highlight-active-color = accent;
      index-bg = background;
      index-fg = foreground;
      index-active-bg = lighter_background;
      index-active-fg = foreground;
      recolor-lightcolor = background;
      recolor-darkcolor = foreground;
    };
  };
}
