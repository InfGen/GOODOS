#!/bin/bash
Xvfb :99 -screen 0 1920x1080x24 -nolisten tcp -nolisten unix &
XVFB_PID=$!
sleep 2

export DISPLAY=:99
icewm-session &
ICEWM_PID=$!
sleep 2

# configure pcmanfm for this user
mkdir -p ~/.config/pcmanfm/default/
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

pcmanfm --desktop &
PCMANFM_PID=$!
sleep 3

xsetroot -cursor_name left_ptr

scrot /home/user/aios_desktop_grid.png

kill $PCMANFM_PID
kill $ICEWM_PID
kill $XVFB_PID
