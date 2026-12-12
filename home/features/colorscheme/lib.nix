{
  config,
  lib,
  pkgs,
  ...
}:

with lib;
let
  cfg = config.features.colorscheme;
  inherit (cfg) palette;
  hex = color: removePrefix "#" color;
  rgb =
    color:
    concatMapStringsSep ", " (i: toString (fromHexString (substring i 2 (hex color)))) [
      0
      2
      4
    ];

  # NOTE: Template data: {{<role>.hex}} (without '#'), {{<role>.rgb}} ("r, g, b") and
  # {{#roles}} ... {{/roles}} iterating over { name, kebab (dashes instead of underscores), hex }
  data =
    mapAttrs (_: color: {
      hex = hex color;
      rgb = rgb color;
    }) palette
    // {
      roles = mapAttrsToList (name: color: {
        inherit name;
        kebab = replaceStrings [ "_" ] [ "-" ] name;
        hex = hex color;
      }) palette;
    };

  render =
    let
      mustache = getExe pkgs.mustache-go;
    in
    name:
    pkgs.runCommandLocal (baseNameOf name)
      {
        data = builtins.toJSON data;
        passAsFile = [ "data" ];
      }
      ''
        ${mustache} --allow-missing-variables=false "$dataPath" ${./templates + "/${name}.mustache"} > $out
      '';
in
{
  config.lib.colorscheme = {
    inherit palette hex rgb;

    # NOTE: Whether the generated config applies (the active theme doesn't theme the app natively)
    generated = app: !(elem app cfg.native);

    # NOTE: Theme-shipped file, or ./templates/<name>.mustache rendered with the palette
    file = name: cfg.files.${name} or (render name);

    # NOTE: Palette roles as GTK CSS color definitions (@role)
    cssColors = concatStrings (
      mapAttrsToList (role: color: "@define-color ${role} ${color};\n") palette
    );
  };
}
