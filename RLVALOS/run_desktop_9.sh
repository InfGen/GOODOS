#!/bin/bash
Xvfb :99 -screen 0 1920x1080x24 -nolisten tcp -nolisten unix &
XVFB_PID=$!
sleep 2

export DISPLAY=:99
icewm-session &
ICEWM_PID=$!
sleep 2

# Use feh to set the wallpaper
feh --bg-scale AIOS/aios_wallpaper.png &
xsetroot -cursor_name left_ptr
sleep 1

# Move the mouse to center
xdotool mousemove 960 540

# Take a screenshot
scrot /home/user/aios_with_wallpaper.png

kill $ICEWM_PID
kill $XVFB_PID
