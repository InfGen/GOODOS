#!/bin/bash
Xvfb :99 -screen 0 1920x1080x24 -nolisten tcp -nolisten unix &
XVFB_PID=$!
sleep 2

export DISPLAY=:99
icewm-session &
ICEWM_PID=$!
sleep 2

xsetroot -solid "#0078D7" -cursor_name left_ptr

# Open pcmanfm (File Explorer) in the workspace directory
pcmanfm /workspace &
PCMANFM_PID=$!
sleep 3

# Move the mouse to the center of the file explorer
xdotool mousemove 600 400

# Take a screenshot
scrot /home/user/aios_file_explorer.png

kill $PCMANFM_PID
kill $ICEWM_PID
kill $XVFB_PID
