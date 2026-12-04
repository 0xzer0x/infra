{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    sof-firmware
    batsignal
    brightnessctl
    bluez
    wireshark
  ];

  programs = {
    wireshark = {
      enable = true;
      dumpcap.enable = true;
    };
  };
}
