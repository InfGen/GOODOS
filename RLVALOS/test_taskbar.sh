#!/bin/bash
Xvfb :99 -screen 0 1920x1080x24 -nolisten tcp -nolisten unix &
XVFB_PID=$!
sleep 2

export DISPLAY=:99
export XCURSOR_SIZE=24
export XCURSOR_THEME=Adwaita

mkdir -p ~/.icewm/taskbar
cp RLVAL/rlval_logo.xpm ~/.icewm/taskbar/icewm.xpm
cp RLVAL/rlval_logo.xpm ~/.icewm/taskbar/start.xpm
cp RLVAL/rlval_logo.xpm ~/.icewm/taskbar/linux.xpm

echo 'Theme="default"' > ~/.icewm/theme
echo 'ShowTaskBar=1' > ~/.icewm/preferences
echo 'TaskBarAtTop=0' >> ~/.icewm/preferences
echo 'TaskBarShowWindows=1' >> ~/.icewm/preferences
echo 'TaskBarShowWindowIcons=1' >> ~/.icewm/preferences
echo 'TaskBarShowWindowTitles=1' >> ~/.icewm/preferences
echo 'TaskBarShowTray=1' >> ~/.icewm/preferences
echo 'TaskBarShowWorkspaces=0' >> ~/.icewm/preferences

# Add recommended apps to toolbar
cat << 'TB' > ~/.icewm/toolbar
prog "Browser" "web-browser" firefox-esr
prog "Files" "system-file-manager" pcmanfm
prog "Terminal" "utilities-terminal" xterm
TB

icewm-session &
ICEWM_PID=$!
sleep 2

feh --bg-scale RLVAL/rlval_wallpaper.png &

xsetroot -cursor_name left_ptr
xdotool mousemove 50 1050

scrot -p /home/user/rlval_taskbar_test.png

kill $ICEWM_PID
kill $XVFB_PID
