{ pkgs, ... }:

{
  audioctl = pkgs.callPackage ./audioctl.nix { };
}
