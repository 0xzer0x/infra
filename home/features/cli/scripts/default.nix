{
  config,
  pkgs,
  ...
}:

{
  home.packages = [
    pkgs.bc
    (pkgs.audioctl.override {
      highlightColor = config.features.colorscheme.palette.bright_blue;
    })
    (import ./passgen.nix { inherit pkgs; })
    (import ./vm-init.nix { inherit pkgs; })
  ];
}
