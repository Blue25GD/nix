{ config, pkgs, ... }:
{
  systemd.user.services.spacenav-ws = {
    Unit = {
      Description = "SpaceNav WebSocket Server";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };

    Service = {
      ExecStart = "/run/current-system/sw/bin/spacenav-ws serve";
      Restart = "on-failure";
      RestartSec = 5;
    };

    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };
}
