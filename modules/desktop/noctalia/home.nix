{ ... }:
{
  flake.homeModules.noctalia = {
    programs.noctalia = {
      enable = true;
      settings = {
        bar.default = {
          end = [
            "tray"
            "battery"
            "notifications"
            "screenshot"
          ];
          start = [ "workspaces" ];
        };
        calendar = {
          account.calendar = {
            color = "primary";
            name = "Calendar";
            type = "google";
          };
          enabled = true;
        };
        config_version = 20;
        hooks.wallpaper_changed = "noctalia firefox-theme install && noctalia firefox-theme update";
        lockscreen_widgets = {
          enabled = false;
          grid = {
            cell_size = 16;
            major_interval = 4;
            visible = true;
          };
          schema_version = 2;
          widget = {
            "lockscreen-login-box@HDMI-A-1" = {
              box_height = 196.0;
              box_width = 810.0;
              cx = 960.0;
              cy = 898.0;
              output = "HDMI-A-1";
              placement_height = 1080.0;
              placement_width = 1920.0;
              rotation = 0.0;
              settings = {
                background_color = "surface_container";
                background_opacity = 0.88;
                background_radius = 12.0;
                center_password_text = false;
                input_opacity = 1.0;
                input_radius = 6.0;
                layout = "regular";
                show_caps_lock = true;
                show_keyboard_layout = true;
                show_login_button = true;
                show_media = true;
                show_media_controls = true;
                show_password_reveal = true;
                show_session_buttons = true;
                show_unlock_hint = true;
                show_weather = true;
              };
              type = "login_box";
            };
            "lockscreen-login-box@WAYLAND-1" = {
              box_height = 196.0;
              box_width = 608.0;
              cx = 320.0;
              cy = 178.0;
              output = "WAYLAND-1";
              placement_height = 360.0;
              placement_width = 640.0;
              rotation = 0.0;
              settings = {
                background_color = "surface_container";
                background_opacity = 0.88;
                background_radius = 12.0;
                center_password_text = false;
                input_opacity = 1.0;
                input_radius = 6.0;
                layout = "regular";
                show_caps_lock = true;
                show_keyboard_layout = true;
                show_login_button = true;
                show_media = true;
                show_media_controls = true;
                show_password_reveal = true;
                show_session_buttons = true;
                show_unlock_hint = true;
                show_weather = true;
              };
              type = "login_box";
            };
            "lockscreen-login-box@eDP-1" = {
              box_height = 196.0;
              box_width = 810.0;
              cx = 960.0;
              cy = 957.3333740234375;
              output = "eDP-1";
              placement_height = 1200.0;
              placement_width = 1920.0;
              rotation = 0.0;
              settings = {
                background_color = "surface_container";
                background_opacity = 0.88;
                background_radius = 12.0;
                center_password_text = false;
                input_opacity = 1.0;
                input_radius = 6.0;
                layout = "regular";
                show_caps_lock = true;
                show_keyboard_layout = true;
                show_login_button = true;
                show_media = true;
                show_media_controls = true;
                show_password_reveal = true;
                show_session_buttons = true;
                show_unlock_hint = true;
                show_weather = true;
              };
              type = "login_box";
            };
          };
          widget_order = [
            "lockscreen-login-box@WAYLAND-1"
            "lockscreen-login-box@eDP-1"
            "lockscreen-login-box@HDMI-A-1"
          ];
        };
        shell = {
          app_icon_color = "on_primary";
          avatar_path = "/home/clemmie/.wallpapers/leonpfp.jpg";
          font_family = "IBM Plex Mono";
          screen_time_enabled = true;
        };
        theme = {
          mode = "light";
          source = "wallpaper";
          templates = {
            builtin_ids = [
              "cava"
              "gtk3"
              "gtk4"
              "ghostty"
              "mango"
              "qt"
            ];
            community_ids = [ "pywalfox" ];
          };
          wallpaper_scheme = "faithful";
        };
        wallpaper = {
          directory = ".wallpapers";
          fill_mode = "stretch";
        };
      };
    };
  };
}
