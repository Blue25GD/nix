{ config, pkgs, ... }:

{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
  };

  xdg.portal = {
    enable = true;

    extraPortals = with pkgs; [
      xdg-desktop-portal-hyprland
      xdg-desktop-portal-gtk
    ];

    config = {
      common = {
        default = [ "gtk" ];
      };

      hyprland = {
        default = [
          "hyprland"
          "gtk"
        ];
      };
    };
  };

  # programs.dolphin.enable = true;

  security.polkit.enable = true;

  nixpkgs.overlays = [
    (final: prev: {
      albert = prev.albert.overrideAttrs (old: {
        postPatch = (old.postPatch or "") + ''
          sed -i '1i #include <QFileInfo>' src/icon/filetypeicon.cpp
        '';
      });
    })
  ];

  environment.systemPackages = with pkgs; [
    mako
    kdePackages.dolphin
    kdePackages.ark
    kdePackages.qtsvg
    file-roller
    wl-clipboard
    cliphist
    brightnessctl
    grim
    slurp
    playerctl
    kitty
    uwsm
    hyprpolkitagent
    hyprcursor
    hyprpaper
    albert
    libnotify
    quickshell
  ];

  programs.dconf.enable = true;

  xdg.mime.defaultApplications = {
    "inode/directory" = "dolphin.desktop";
  };

  services.greetd = {
    enable = true;
    settings.default_session = {
      command = "${pkgs.tuigreet}/bin/tuigreet --time";
      user = "greeter";
    };
  };
}
