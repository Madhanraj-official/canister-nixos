#!/usr/bin/python3
import os
import time
import random
import sys
arg = sys.argv
version = 1.0
engine = arg[1]
state = True
while True:
    if arg[1]=="--help" or arg[1]=="-h"  :
        print(f"""
canister slideWall

version {version}

available commands wallpaper ['engine-type','path','seconds']
    engine-type     -> swww or hyprpaper
                        if using swww you must run swww-daemon and swww init after run this application
    path            -> automatically add home path on define from home path and only enter directory path
                        like home -> user -> Desktop -> wallpaper
                            you only define Desktop/wallpaper
                        your wallpaper path must have one 'default.png' wallpaper file
                            because this wallpaper is a startup wallpaper
    seconds         -> 10 ,15 or more
    --help | -h     -> show help
    --version | -v  -> show version
example:
    wallpaper swww wallpaper 15
        """)
        break
    if arg[1]=="--version" or arg[1]=="-v"  :
        print(f"version {version}")
        break
    home = os.environ["HOME"]
    wallpapers_path = os.path.join(home,arg[2])
    wallpapers = os.listdir(wallpapers_path)
    wallpaper = random.choice(wallpapers)
    wallpaper_path = os.path.join(wallpapers_path,wallpaper)
    if engine == 'swww':
        if state:
            os.system("killall -e wallpaper ")
            os.system(f"swww img {wallpapers_path}/default.png  --transition-type center")
            state=False
        else:
            os.system(f"swww img {wallpaper_path}  --transition-type any")
    elif engine == 'hyprpaper':
        hyprpaper = open(os.path.join(home,'.config','hypr','hyprpaper.conf'),'w')
        os.system("killall -e hyprpaper ")
        time.sleep(1)
        hyprpaper.write(f"""
preload = {wallpaper_path}
wallpaper = ,{wallpaper_path}
splash = true

        """)
        os.system(f"hyprpaper & > /dev/null 2>&1")
    time.sleep(int(arg[3]))