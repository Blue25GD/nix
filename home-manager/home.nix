{ config, pkgs, ... }: {
  imports = [
    ./git.nix
    ./bash.nix
    ./hyprland/hyprland.nix
  ];

  home = {
    username = "alex";
    homeDirectory = "/home/alex";
    stateVersion = "26.11";
  };
}
