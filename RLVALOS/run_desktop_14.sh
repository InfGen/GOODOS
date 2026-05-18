#!/bin/bash
Xvfb :99 -screen 0 1920x1080x24 -nolisten tcp -nolisten unix &
XVFB_PID=$!
sleep 2

export DISPLAY=:99
export XCURSOR_SIZE=64
export XCURSOR_THEME=Adwaita

icewm-session &
ICEWM_PID=$!
sleep 2

mkdir -p ~/Desktop ~/.config/pcmanfm/default/
cat << 'CFG' > ~/.config/pcmanfm/default/desktop-items-0.conf
[*]
wallpaper_mode=stretch
wallpaper_common=1
wallpaper=/home/user/AIOS/aios_wallpaper.png
desktop_bg=#000000
desktop_shadow=#000000
desktop_fg=#ffffff
desktop_font=Sans 12
show_wm_menu=0
sort=mtime;ascending;
show_documents=0
show_trash=0
show_mounts=0
CFG

cat << 'APP' > ~/Desktop/Internet.desktop
[Desktop Entry]
Type=Application
Name=Internet Settings
Exec=python3 /home/user/AIOS/aios_internet_settings.py
Icon=network-wired
Categories=Settings;Network;
APP
chmod +x ~/Desktop/*.desktop

pcmanfm --desktop &
PCMANFM_PID=$!
sleep 3

# Launch our new internet settings UI
python3 /home/user/AIOS/aios_internet_settings.py &
PY_PID=$!
sleep 2

xsetroot -cursor_name left_ptr
xdotool mousemove 960 540

scrot -p /home/user/aios_internet_settings_wifi.png

kill $PY_PID
kill $PCMANFM_PID
kill $ICEWM_PID
kill $XVFB_PID
