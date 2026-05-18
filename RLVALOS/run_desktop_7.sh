#!/bin/bash
Xvfb :99 -screen 0 1920x1080x24 -nolisten tcp -nolisten unix &
XVFB_PID=$!
sleep 2

export DISPLAY=:99
icewm-session &
ICEWM_PID=$!
sleep 2

xsetroot -solid "#0078D7" -cursor_name left_ptr

# Open a few apps so we can see them in the taskbar
pcmanfm /workspace &
PCMANFM_PID=$!
sleep 2

mousepad &
MOUSEPAD_PID=$!
sleep 2

lxappearance &
LXAPP_PID=$!
sleep 2

# Move the mouse so the cursor is visible
xdotool mousemove 400 300

# Take a screenshot
scrot /home/user/aios_taskbar_icons.png

kill $LXAPP_PID
kill $MOUSEPAD_PID
kill $PCMANFM_PID
kill $ICEWM_PID
kill $XVFB_PID
