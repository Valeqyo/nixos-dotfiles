{ config, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;
  
  environment.systemPackages = [
    pkgs.neovim 
    pkgs.micro
    pkgs.wget
    pkgs.git
    pkgs.kitty
    pkgs.p7zip
    pkgs.networkmanagerapplet
    pkgs.brightnessctl
    pkgs.gsettings-desktop-schemas
    pkgs.sbctl # Secure boot
  ];

  programs.fish.enable = true; # Lascialo per forza
  programs.thunar.enable = true;
  programs.steam.enable = true;

  nixpkgs.config.permittedInsecurePackages = [
    "qutebrowser-3.7.0"
  ];
}
