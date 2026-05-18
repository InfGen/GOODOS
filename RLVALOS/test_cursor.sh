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

pcmanfm --desktop &
PCMANFM_PID=$!
sleep 3

xsetroot -cursor_name left_ptr
xdotool mousemove 960 540

scrot -p /home/user/aios_cursor_test.png

kill $PCMANFM_PID
kill $ICEWM_PID
kill $XVFB_PID
