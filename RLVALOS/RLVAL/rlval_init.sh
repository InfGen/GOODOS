#!/bin/bash
set -e

echo "Welcome to RLVAL Desktop Environment"

# Start the virtual framebuffer
Xvfb :99 -screen 0 ${RESOLUTION} -nolisten tcp -nolisten unix &
XVFB_PID=$!

sleep 1

# Start the Windows-like Desktop Environment
icewm-session &
ICEWM_PID=$!

pcmanfm --desktop &

export XCURSOR_SIZE=24
export XCURSOR_THEME=Adwaita
xsetroot -cursor_name left_ptr

x11vnc -display :99 -nopw -forever -quiet -bg

echo "RLVAL is ready. VNC available on port 5900."

exec "$@"
