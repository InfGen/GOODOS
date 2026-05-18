#!/bin/bash
# Start Xvfb
Xvfb :99 -screen 0 1920x1080x24 -nolisten tcp -nolisten unix &
XVFB_PID=$!
sleep 2

# Set the display
export DISPLAY=:99

# Configure IceWM to look like our AIOS Windows style
mkdir -p ~/.icewm
echo 'Theme="default"' > ~/.icewm/theme
echo 'ShowTaskBar=1' > ~/.icewm/preferences
echo 'TaskBarAtTop=0' >> ~/.icewm/preferences

# Start IceWM
icewm-session &
ICEWM_PID=$!

# Wait for IceWM to initialize
sleep 2

# Set background to a simple color (like Windows blue)
xsetroot -solid "#0078D7" -cursor_name left_ptr

# Move mouse to the center
xdotool mousemove 960 540

# Move mouse to the start button to "hover" it
xdotool mousemove 20 1060

# Take a screenshot
scrot /home/user/aios_desktop.png

# Kill processes
kill $ICEWM_PID
kill $XVFB_PID
