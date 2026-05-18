#!/bin/bash
Xvfb :99 -screen 0 1920x1080x24 -nolisten tcp -nolisten unix &
XVFB_PID=$!
sleep 2

export DISPLAY=:99
icewm-session &
ICEWM_PID=$!
sleep 2

xsetroot -solid "#0078D7" -cursor_name left_ptr

# Open mousepad
mousepad /workspace/agent_notes.txt &
MOUSEPAD_PID=$!
sleep 2

# Type some text using xdotool
xdotool search --class mousepad windowactivate
sleep 0.5
xdotool type "AIOS Agent Notes:"
xdotool key Return
xdotool type "1. Explore the file system"
xdotool key Return
xdotool type "2. Gather information"
xdotool key Return
xdotool type "3. Make decisions based on screen state"

# Move the mouse to the Start menu button (bottom left) and click to open it
xdotool mousemove 0 1080 click 1
sleep 1

# Move mouse to somewhere in the middle so the cursor is visible
xdotool mousemove 500 500

# Take a screenshot
scrot /home/user/aios_start_notepad.png

kill $MOUSEPAD_PID
kill $ICEWM_PID
kill $XVFB_PID
