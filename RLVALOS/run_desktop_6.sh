#!/bin/bash
Xvfb :99 -screen 0 1920x1080x24 -nolisten tcp -nolisten unix &
XVFB_PID=$!
sleep 2

export DISPLAY=:99
icewm-session &
ICEWM_PID=$!
sleep 2

xsetroot -solid "#0078D7" -cursor_name left_ptr

# Open Appearance Settings and Display Settings
lxappearance &
LXAPP_PID=$!
sleep 1

lxrandr &
LXRANDR_PID=$!
sleep 2

# Move the mouse so the cursor is visible
xdotool mousemove 800 500

# Take a screenshot
scrot /home/user/aios_settings.png

kill $LXAPP_PID
kill $LXRANDR_PID
kill $ICEWM_PID
kill $XVFB_PID
