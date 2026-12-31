{ config, ... }:

{
  programs.hyprlock = {
    enable = true;
    extraConfig = ''
      background {
        path = ${config.home.homeDirectory}/.config/hypr/wallpaper.jpg
        blur_passes = 2
        blur_size = 5
      }

      general {
        hide_cursor = true
        ignore_empty_input = true
      }

      label {
        text = $TIME
        font_size = 64
        position = 0, 120
        halign = center
        valign = center
      }

      input-field {
        size = 320, 56
        position = 0, -80
        halign = center
        valign = center
        dots_center = true
        fade_on_empty = false
        outline_thickness = 2
        outer_color = rgba(255, 255, 255, 0.35)
        inner_color = rgba(0, 0, 0, 0.55)
        font_color = rgb(255, 255, 255)
        placeholder_text = Password
      }
    '';
  };

  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "pidof hyprlock || hyprlock";
        before_sleep_cmd = "loginctl lock-session";
        after_sleep_cmd = "hyprctl dispatch dpms on";
        ignore_dbus_inhibit = false;
      };

      listener = [
        {
          timeout = 300;
          on-timeout = "loginctl lock-session";
        }
        {
          timeout = 600;
          on-timeout = "hyprctl dispatch dpms off";
          on-resume = "hyprctl dispatch dpms on";
        }
      ];
    };
  };
}
