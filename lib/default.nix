{ lib, ... }:

let
  # NOTE: User environment helper utilities
  # NOTE: Dotted names enable nested features, e.g. "shell.fish" -> shell.fish.enable
  enableFeatures =
    features:
    lib.foldl' lib.recursiveUpdate { } (
      map (name: lib.setAttrByPath (lib.splitString "." name ++ [ "enable" ]) true) features
    );

  desktopConfiguration =
    { features, terminal }:
    (enableFeatures features)
    // {
      terminal.default = terminal;
    };

  featuresConfiguration =
    {
      colorscheme,
      terminal,
      cliFeatures,
      desktopFeatures,
      programmingFeatures,
    }:
    {
      colorscheme.active = colorscheme;
      cli = enableFeatures cliFeatures;
      programming = enableFeatures programmingFeatures;
      desktop = desktopConfiguration {
        inherit terminal;
        features = desktopFeatures;
      };
    };
in
{
  inherit enableFeatures desktopConfiguration featuresConfiguration;
}
