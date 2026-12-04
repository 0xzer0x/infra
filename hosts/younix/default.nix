{
  imports = [
    ../common
    ./hardware.nix
    ./network.nix
  ];

  networking.hostName = "younix";
  customization.users.youfathy.hashedPasswordFile.enable = true;
}
