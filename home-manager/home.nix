{ config, pkgs, ... }: {
  imports = [
    ./git.nix
    ./bash.nix
    ./hyprland/hyprland.nix
    ./kitty.nix
    ./hyprland/lock-idle.nix
    ./spacenav-ws.nix
    ./albert.nix
  ];

  home = {
    username = "alex";
    homeDirectory = "/home/alex";
    stateVersion = "26.11";
  };
}
