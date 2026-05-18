#!/bin/bash
# Remove the old incorrect RUN block from Dockerfile
sed -i '/RUN mkdir -p \/home\/agent\/Desktop/,/chown -R agent:agent \/home\/agent\/Desktop \/home\/agent\/.config/d' AIOS/Dockerfile

# Add the correct one
sed -i '/USER agent/i \
# Set up desktop icons and wallpaper configuration\n\
RUN mkdir -p /home/agent/Desktop /home/agent/.config/pcmanfm/default/ && \\\n\
    echo -e "[Desktop Entry]\\nType=Application\\nName=Files\\nExec=pcmanfm\\nIcon=system-file-manager" > /home/agent/Desktop/Files.desktop && \\\n\
    echo -e "[Desktop Entry]\\nType=Application\\nName=Notepad\\nExec=mousepad\\nIcon=accessories-text-editor" > /home/agent/Desktop/Notepad.desktop && \\\n\
    echo -e "[Desktop Entry]\\nType=Application\\nName=Terminal\\nExec=xterm\\nIcon=utilities-terminal" > /home/agent/Desktop/Terminal.desktop && \\\n\
    echo -e "[Desktop Entry]\\nType=Application\\nName=Appearance\\nExec=lxappearance\\nIcon=preferences-desktop-theme" > /home/agent/Desktop/Appearance.desktop && \\\n\
    echo -e "[Desktop Entry]\\nType=Application\\nName=Display\\nExec=lxrandr\\nIcon=preferences-desktop-display" > /home/agent/Desktop/Display.desktop && \\\n\
    chmod +x /home/agent/Desktop/*.desktop && \\\n\
    echo -e "[*]\\nwallpaper_mode=stretch\\nwallpaper_common=1\\nwallpaper=/usr/local/share/aios_wallpaper.png\\ndesktop_bg=#000000\\ndesktop_shadow=#000000\\ndesktop_fg=#ffffff\\ndesktop_font=Sans 12\\nshow_wm_menu=0\\nsort=mtime;ascending;\\nshow_documents=0\\nshow_trash=0\\nshow_mounts=0" > /home/agent/.config/pcmanfm/default/desktop-items-0.conf && \\\n\
    chown -R agent:agent /home/agent/Desktop /home/agent/.config\n' AIOS/Dockerfile

