{config, pkgs, ...}:
{
  environment.systemPackages = with pkgs; [
    intellij-idea
    android-studio
  ];
}