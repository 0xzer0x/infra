{
  config,
  lib,
  pkgs,
  ...
}:

with lib;
let
  cfg = config.features.desktop.qt;
in
{
  options.features.desktop.qt.enable = mkEnableOption "Enable GTK theming";

  imports = [
    ./qt5ct.nix
    ./qt6ct.nix
  ];

  config = mkIf cfg.enable {
    qt = {
      enable = true;
      platformTheme.name = "qtct";
      style.name = "breeze";
    };

    # NOTE: Fix KDE applications theming and icons
    # Ref: https://github.com/DarkKronicle/nazarick/blob/cd4d87d2399f3025bc618ecf1b5471804010b7a2/modules/home/gui/qt/default.nix#L127
    xdg.configFile."kdeglobals".source = pkgs.concatText "kdeglobals" [
      (pkgs.writeText "kdeglobals-settings" (
        lib.generators.toINI { } {
          General = {
            TerminalApplication = config.features.desktop.terminal.default;
          };
          Wallet = {
            Enabled = false;
          };
          UiSettings = {
            ColorScheme = "*";
          };
          Icons = {
            Theme = config.features.colorscheme.icons.name;
          };
        }
      ))
      (config.lib.colorscheme.file "kdeglobals.colors")
    ];
  };
}
