#!/bin/bash
Xvfb :99 -screen 0 1920x1080x24 -nolisten tcp -nolisten unix &
XVFB_PID=$!
sleep 2

export DISPLAY=:99
icewm-session &
ICEWM_PID=$!
sleep 2

# Set up desktop layout to show the new shortcut
mkdir -p ~/Desktop ~/.config/pcmanfm/default/
cat << 'CFG' > ~/.config/pcmanfm/default/desktop-items-0.conf
[*]
wallpaper_mode=stretch
wallpaper_common=1
wallpaper=/home/user/AIOS/aios_wallpaper.png
desktop_bg=#000000
desktop_shadow=#000000
desktop_fg=#ffffff
desktop_font=Sans 12
show_wm_menu=0
sort=mtime;ascending;
show_documents=0
show_trash=0
show_mounts=0
CFG

cat << 'APP' > ~/Desktop/Files.desktop
[Desktop Entry]
Type=Application
Name=Files
Exec=pcmanfm
Icon=system-file-manager
APP

cat << 'APP' > ~/Desktop/Notepad.desktop
[Desktop Entry]
Type=Application
Name=Notepad
Exec=mousepad
Icon=accessories-text-editor
APP

cat << 'APP' > ~/Desktop/Command_Prompt.desktop
[Desktop Entry]
Type=Application
Name=Command Prompt
Exec=xterm -bg black -fg "#33ff33" -fa "DejaVu Sans Mono" -fs 11 -title "AIOS Command Prompt" -e "bash --rcfile ~/.bashrc"
Icon=utilities-terminal
APP

cat << 'APP' > ~/Desktop/Appearance.desktop
[Desktop Entry]
Type=Application
Name=Appearance
Exec=lxappearance
Icon=preferences-desktop-theme
APP

cat << 'APP' > ~/Desktop/Display.desktop
[Desktop Entry]
Type=Application
Name=Display
Exec=lxrandr
Icon=preferences-desktop-display
APP

cat << 'APP' > ~/Desktop/Browser.desktop
[Desktop Entry]
Type=Application
Name=Browser
Exec=firefox-esr
Icon=web-browser
APP
chmod +x ~/Desktop/*.desktop

pcmanfm --desktop &
PCMANFM_PID=$!
sleep 3

# Launch the browser so we can see it in the screenshot
# We need to run firefox headless mode conceptually, or disable sandboxing if required by root
firefox-esr &
FIREFOX_PID=$!
sleep 6

xsetroot -cursor_name left_ptr
xdotool mousemove 960 540

scrot /home/user/aios_browser.png

kill $FIREFOX_PID
kill $PCMANFM_PID
kill $ICEWM_PID
kill $XVFB_PID
