-- -  _   _                  _                 _  
-- - | | | |_   _ _ __  _ __| | __ _ _ __   __| | 
-- - | |_| | | | | '_ \| '__| |/ _` | '_ \ / _` | 
-- - |  _  | |_| | |_) | |  | | (_| | | | | (_| | 
-- - |_| |_|\__, | .__/|_|  |_|\__,_|_| |_|\__,_| 
-- -        |___/|_|                              
-- -  
-- - ----------------------------------------------------- 
-- - IMPORTANT: Don't overwrite ML4W configuration.
-- - Create your own custom configuration variation instead.
-- - https://github.com/mylinuxforwork/dotfiles/wiki/Configuration-Variations

-- - ----------------------------------------------------- 
-- - Monitor
-- - ----------------------------------------------------- 
-- -require("conf/monitor.conf

-- - ----------------------------------------------------- 
-- - Cursor
-- - ----------------------------------------------------- 
-- -source = ~/.config/hypr/conf/cursor.conf

-- - ----------------------------------------------------- 
-- - Environment
-- - ----------------------------------------------------- 
-- -source = ~/.config/hypr/conf/environment.conf

-- - ----------------------------------------------------- 
-- - Keyboard
-- - ----------------------------------------------------- 
-- -source = ~/.config/hypr/conf/keyboard.conf

-- - ----------------------------------------------------- 
-- - Load pywal color file
-- - ----------------------------------------------------- 
-- -source = ~/.cache/wal/colors-hyprland.conf

-- - ----------------------------------------------------- 
-- - Autostart
-- - ----------------------------------------------------- 
-- -source = ~/.config/hypr/conf/autostart.conf

-- - ----------------------------------------------------- 
-- - Load configuration files
-- - ----------------------------------------------------- 
-- -source = ~/.config/hypr/conf/window.conf
-- -source = ~/.config/hypr/conf/decoration.conf
-- -source = ~/.config/hypr/conf/layout.conf
-- -source = ~/.config/hypr/conf/workspace.conf
-- -source = ~/.config/hypr/conf/misc.conf
-- -source = ~/.config/hypr/conf/keybinding.conf
-- -source = ~/.config/hypr/conf/windowrule.conf

-- - ----------------------------------------------------- 
-- - Animation
-- - ----------------------------------------------------- 
-- -source = ~/.config/hypr/conf/animation.conf

-- - ----------------------------------------------------- 
-- - Environment for xdg-desktop-portal-hyprland
-- - ----------------------------------------------------- 
-- -exec-once=dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP

-- - ----------------------------------------------------- 
-- - ML4W Configuration
-- - ----------------------------------------------------- 
-- -source = ~/.config/hypr/conf/ml4w.conf

-- - ----------------------------------------------------- 
-- - Custom
-- - ----------------------------------------------------- 
-- -source = ~/.config/hypr/conf/custom.conf



--------------------------------------------------------------------------------------------------------------------

------------------------------
------  CANISTER LINUX  ------
------------------------------


----------------
--- MONITORS ---
----------------

require("moniters.moniter-1920x1080")
------------------
---  HYPRLAND  ---
------------------


-----------------
--- AUTOSTART ---
-----------------
require("general.autostart")

-----------------------------
--- ENVIRONMENT VARIABLES ---
-----------------------------
-- env = XDG_CURRENT_DESKTOP,Hyprland
require("environments.env")

---------------------
--- LOOK AND FEEL ---
---------------------

require("general.general")

-------------
--- INPUT ---
-------------

require("general.input")

--------------------
--- KEYBINDINGSS ---
--------------------

require("general.keybind")

--------------------
---  DECORATION  ---
--------------------

require("decorations.decoration-mimal")

------------------
---    MISC    ---
------------------

-require("general.misc")

-----------------
---   GROUP   ---
-----------------

require("general.group")

-------------------
---   GESTURE   ---
-------------------

require("gesture.three-finger-gesture")

-------------------
---  ANIMATION  ---
-------------------

-- - require("animations/animations-fast")
require("animations.animation-dynamic")

---------------------
---  WINDOWRULES  ---
---------------------

-- - require("windowrules/default.lua

-- -blurls = waybar
-- - xwayland {
-- -   enabled = true
-- - }

