#!/bin/bash
Xvfb :99 -screen 0 1920x1080x24 -nolisten tcp -nolisten unix &
XVFB_PID=$!
sleep 2

export DISPLAY=:99
icewm-session &
ICEWM_PID=$!
sleep 2

xsetroot -solid "#0078D7" -cursor_name left_ptr

# Move the mouse so the cursor is visible
xdotool mousemove 20 1060

# Take a screenshot focusing on the start menu
scrot /home/user/aios_custom_logo.png

kill $ICEWM_PID
kill $XVFB_PID
