{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    spacenavd
    spacenav-cube-example
    xhost
    uv
  ];

  environment.etc."spnavrc".text =
    builtins.readFile ./spnavrc;

  hardware.spacenavd.enable = true;
}