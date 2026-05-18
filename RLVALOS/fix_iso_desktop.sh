#!/bin/bash
# Remove the old incorrect lines from build_iso.sh
sed -i '/mkdir -p \/home\/build\/aports\/scripts\/aios-overlay\/etc\/skel\/Desktop/d' AIOS/build_iso.sh
sed -i '/echo "\[Desktop Entry\]/d' AIOS/build_iso.sh
sed -i '/chmod +x \/home\/build\/aports\/scripts\/aios-overlay\/etc\/skel\/Desktop/d' AIOS/build_iso.sh
sed -i '/echo "\[\*\]/d' AIOS/build_iso.sh

# Add the correct multi-line script correctly escaped
sed -i '/profile_aios() {/a \
    mkdir -p /home/build/aports/scripts/aios-overlay/etc/skel/Desktop /home/build/aports/scripts/aios-overlay/etc/skel/.config/pcmanfm/default\n\
    echo -e "[Desktop Entry]\\\\nType=Application\\\\nName=Files\\\\nExec=pcmanfm\\\\nIcon=system-file-manager" > /home/build/aports/scripts/aios-overlay/etc/skel/Desktop/Files.desktop\n\
    echo -e "[Desktop Entry]\\\\nType=Application\\\\nName=Notepad\\\\nExec=mousepad\\\\nIcon=accessories-text-editor" > /home/build/aports/scripts/aios-overlay/etc/skel/Desktop/Notepad.desktop\n\
    echo -e "[Desktop Entry]\\\\nType=Application\\\\nName=Terminal\\\\nExec=xterm\\\\nIcon=utilities-terminal" > /home/build/aports/scripts/aios-overlay/etc/skel/Desktop/Terminal.desktop\n\
    echo -e "[Desktop Entry]\\\\nType=Application\\\\nName=Appearance\\\\nExec=lxappearance\\\\nIcon=preferences-desktop-theme" > /home/build/aports/scripts/aios-overlay/etc/skel/Desktop/Appearance.desktop\n\
    echo -e "[Desktop Entry]\\\\nType=Application\\\\nName=Display\\\\nExec=lxrandr\\\\nIcon=preferences-desktop-display" > /home/build/aports/scripts/aios-overlay/etc/skel/Desktop/Display.desktop\n\
    chmod +x /home/build/aports/scripts/aios-overlay/etc/skel/Desktop/*.desktop\n\
    echo -e "[*]\\\\nwallpaper_mode=stretch\\\\nwallpaper_common=1\\\\nwallpaper=/usr/local/share/aios_wallpaper.png\\\\ndesktop_bg=#000000\\\\ndesktop_shadow=#000000\\\\ndesktop_fg=#ffffff\\\\ndesktop_font=Sans 12\\\\nshow_wm_menu=0\\\\nsort=mtime;ascending;\\\\nshow_documents=0\\\\nshow_trash=0\\\\nshow_mounts=0" > /home/build/aports/scripts/aios-overlay/etc/skel/.config/pcmanfm/default/desktop-items-0.conf\
' AIOS/build_iso.sh
