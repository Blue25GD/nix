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

  services.udev.packages = [ pkgs.swayosd ];

  systemd.services.swayosd-libinput-backend = {
    description = "SwayOSD keyboard event backend";
    wantedBy = [ "graphical.target" ];
    partOf = [ "graphical.target" ];
    after = [ "graphical.target" ];
    serviceConfig = {
      Type = "dbus";
      BusName = "org.erikreider.swayosd";
      ExecStart = "${pkgs.swayosd}/bin/swayosd-libinput-backend";
      Restart = "on-failure";
    };
  };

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
    swayosd
    xorg.xhost
    imv
  ];

  programs.dconf.enable = true;

  xdg.mime.defaultApplications = {
    "inode/directory" = "dolphin.desktop";

    "image/png" = "imv.desktop";
    "image/jpeg" = "imv.desktop";
    "image/webp" = "imv.desktop";
    "image/gif" = "imv.desktop";
    "image/bmp" = "imv.desktop";
    "image/tiff" = "imv.desktop";
    "image/svg+xml" = "imv.desktop";
  };

  services.sysc-greet = {
    enable = true;
    compositor = "hyprland";
  };

  systemd.services.greetd.environment.SYSC_COMPOSITOR = "hyprland";
}
