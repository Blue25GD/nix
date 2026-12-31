{ pkgs, ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = true;
    configType = "lua";
    extraConfig = builtins.readFile ./hyprland.lua;
  };

  services.swayosd = {
    enable = true;
    topMargin = 0.9;
  };

  xdg.configFile."hypr/hyprcursor.lua".source = ./hyprcursor.lua;
  xdg.configFile."hypr/hyprpaper.conf".source = ./hyprpaper.conf;
  xdg.configFile."hypr/wallpaper.jpg".source = ./wallpaper.jpg;
  xdg.configFile."hypr/lock-avatar.png".source = ./lock-avatar.png;
  xdg.configFile."mako/config".text = ''
    font=JetBrains Mono 14
    default-timeout=5000
    width=500
  '';


  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;

    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;
  };

  gtk = {
    enable = true;

    cursorTheme = {
      name = "Bibata-Modern-Classic";
      package = pkgs.bibata-cursors;
    };
  };
}
