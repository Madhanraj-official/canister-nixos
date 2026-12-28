-- =========================================================
-- KEY SOURCE
-- =========================================================

hl.source("~/.config/hypr/keybinds/SpecialKeys.conf")

-- =========================================================
-- SPECIAL / MEDIA / SYSTEM BINDS
-- =========================================================

hl.config.bind = {

    -- -----------------------------------------------------
    -- AUDIO CONTROL
    -- -----------------------------------------------------

    { key = "$audio_raise", action = "exec", command = "pactl set-sink-volume @DEFAULT_SINK@ +5%" },
    { key = "$audio_lower", action = "exec", command = "pactl set-sink-volume @DEFAULT_SINK@ -5%" },
    { key = "$audio_mute",  action = "exec", command = "pactl set-sink-mute @DEFAULT_SINK@ toggle" },

    { key = "$audio_play",  action = "exec", command = "playerctl play-pause" },
    { key = "$audio_stop",  action = "exec", command = "playerctl stop" },
    { key = "$audio_next",  action = "exec", command = "playerctl next" },
    { key = "$audio_prev",  action = "exec", command = "playerctl previous" },
    { key = "$audio_pause", action = "exec", command = "playerctl pause" },

    { key = "$audio_rewind",  action = "exec", command = "playerctl position -10" },
    { key = "$audio_forward", action = "exec", command = "playerctl position +10" },

    { key = "$audio_media", action = "exec",
      command = "xdg-open \"$(ls | grep -E '\\.mp4$|\\.mp3$|\\.mkv$|\\.avi$|\\.wav$|\\.flac$' | shuf -n 1)\"" },

    { key = "$audio_mic_mute", action = "exec",
      command = "pactl set-source-mute @DEFAULT_SOURCE@ toggle" },

    -- -----------------------------------------------------
    -- BRIGHTNESS / KEYBOARD LIGHT
    -- -----------------------------------------------------

    { key = "$brightness_up",   action = "exec", command = "brightnessctl set +10%" },
    { key = "$brightness_down", action = "exec", command = "brightnessctl set 10%-" },

    { key = "$kbd_brightness_up",   action = "exec", command = "kbdlight up" },
    { key = "$kbd_brightness_down", action = "exec", command = "kbdlight down" },
    { key = "$kbd_light_toggle",    action = "exec", command = "kbdlight toggle" },

    -- -----------------------------------------------------
    -- POWER / SESSION CONTROL
    -- -----------------------------------------------------

    { key = "$screensaver", action = "exec", command = "xidlehook-client --trigger" },
    { key = "$lock_screen", action = "exec", command = "swaylock" },

    { key = "$sleep",      action = "exec", command = "systemctl suspend" },
    { key = "$suspend",    action = "exec", command = "systemctl suspend" },
    { key = "$hibernate",  action = "exec", command = "systemctl hibernate" },
    { key = "$wake_up",    action = "exec", command = "systemctl resume" },

    { key = "$power_off", action = "exec", command = "systemctl poweroff" },
    { key = "$eject",     action = "exec", command = "eject" },

    -- -----------------------------------------------------
    -- SCREENSHOTS / DISPLAY
    -- -----------------------------------------------------

    { key = "$print",         action = "exec", command = "grim -g \"$(slurp)\"" },
    { key = "$print_screen",  action = "exec", command = "grim ~/Pictures/screenshot.png" },

    { key = "$display", action = "exec", command = "wlr-randr" },

    -- -----------------------------------------------------
    -- APPLICATION SHORTCUTS
    -- -----------------------------------------------------

    { key = "$calculator", action = "exec", command = "qalculate-gtk" },

    { key = "$mail",       action = "exec", command = "xdg-open mailto:" },
    { key = "$www",        action = "exec", command = "xdg-open http://" },
    { key = "$web_search", action = "exec", command = "xdg-open https://www.google.com/search?q=" },
    { key = "$home_page",  action = "exec", command = "xdg-open ~/" },

    { key = "$search",     action = "exec", command = "xdg-open https://www.google.com/search?q=" },
    { key = "$messenger",  action = "exec", command = "xdg-open messenger://" },
    { key = "$shop",       action = "exec", command = "xdg-open https://www.example.com/shop" },
    { key = "$finance",    action = "exec", command = "xdg-open https://www.example.com/finance" },
    { key = "$game",       action = "exec", command = "xdg-open game://" },

    { key = "$my_computer", action = "exec", command = "xdg-open computer:///" },
    { key = "$favorites",   action = "exec", command = "xdg-open favorite:///" },

    { key = "$explorer", action = "exec", command = "xdg-open explorer:///" },
    { key = "$info",     action = "exec", command = "gnome-system-monitor" },
    { key = "$tools",    action = "exec", command = "gnome-system-monitor" },

    -- -----------------------------------------------------
    -- CUSTOM APPS
    -- -----------------------------------------------------

    { key = "$launch_a", action = "exec", command = "application-a" },
    { key = "$launch_b", action = "exec", command = "application-b" },

    { key = "$launch_1", action = "exec", command = "custom-app-1" },
    { key = "$launch_2", action = "exec", command = "custom-app-2" },
    { key = "$launch_3", action = "exec", command = "custom-app-3" },
    { key = "$launch_4", action = "exec", command = "custom-app-4" },
    { key = "$launch_5", action = "exec", command = "custom-app-5" },

    { key = "$launch_7", action = "exec", command = "custom-app-7" },
    { key = "$launch_8", action = "exec", command = "custom-app-8" },
    { key = "$launch_9", action = "exec", command = "custom-app-9" },

    { key = "$launch_c", action = "exec", command = "custom-app-c" },
    { key = "$launch_d", action = "exec", command = "custom-app-d" },
    { key = "$launch_e", action = "exec", command = "custom-app-e" },
    { key = "$launch_f", action = "exec", command = "custom-app-f" },
    { key = "$launch_g", action = "exec", command = "custom-app-g" },
    { key = "$launch_h", action = "exec", command = "custom-app-h" },

    -- -----------------------------------------------------
    -- SYSTEM / NETWORK
    -- -----------------------------------------------------

    { key = "$touchpad_toggle", action = "exec", command = "xinput --toggle-touchpad" },
    { key = "$touchpad_on",     action = "exec", command = "xinput --enable-touchpad" },
    { key = "$touchpad_off",    action = "exec", command = "xinput --disable-touchpad" },

    { key = "$flight_mode", action = "exec", command = "nmcli radio all off" },

    -- -----------------------------------------------------
    -- HYPRLAND ACTIONS
    -- -----------------------------------------------------

    { key = "$rotate_windows", action = "exec", command = "hyprctl dispatch rotate_workspace" },
    { key = "$rotation_lock_toggle", action = "exec", command = "hyprctl dispatch toggle_rotation" },
}