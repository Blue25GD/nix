{ config, ... }:

{
  programs.hyprlock = {
    enable = true;
    extraConfig = ''
      background {
        path = ${config.home.homeDirectory}/.config/hypr/wallpaper.jpg
        blur_passes = 3
        blur_size = 8
      }

      general {
        hide_cursor = true
        ignore_empty_input = true
      }

      image {
        path = ${config.home.homeDirectory}/.config/hypr/lock-avatar.png
        size = 180
        rounding = -1
        position = 0, 140
        halign = center
        valign = center
      }

      label {
        text = $DESC
        font_size = 32
        position = 0, -25
        halign = center
        valign = center
      }

      input-field {
        size = 420, 60
        position = 0, -105
        halign = center
        valign = center
        dots_center = true
        fade_on_empty = false
        outline_thickness = 2
        rounding = 8
        outer_color = rgba(53, 132, 228, 0.9)
        inner_color = rgba(95, 105, 110, 0.72)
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
