{
  config,
  lib,
  pkgs,
  ...
}:

{
  home.packages = [
    pkgs.bc
    (import ./audioctl.nix {
      inherit pkgs;
      highlightColor = config.features.colorscheme.palette.bright_blue;
    })
    (import ./passgen.nix { inherit pkgs; })
    (import ./vm-init.nix { inherit pkgs; })
    (import ./warper.nix { inherit lib pkgs; })
  ];
}
