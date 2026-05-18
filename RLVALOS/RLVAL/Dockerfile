FROM alpine:latest

# RLVAL: A lightweight and user-friendly Linux OS
LABEL maintainer="RLVAL Project"
LABEL description="A minimal, fast, and easy-to-use desktop operating system."

RUN apk add --no-cache \
    bash curl wget git jq python3 py3-pip py3-tkinter nodejs networkmanager wpa_supplicant \
    sudo util-linux coreutils \
    xvfb x11vnc icewm xsetroot ttf-dejavu xdotool xautomation mousepad pcmanfm lxappearance lxrandr feh xterm adwaita-icon-theme firefox-esr

RUN adduser -D -s /bin/bash rlval && \
    echo "rlval ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers

RUN mkdir -p /home/rlval/.icewm && \
    echo 'Theme="default"' > /home/rlval/.icewm/theme && \
    echo 'ShowTaskBar=1' >> /home/rlval/.icewm/preferences && \
    echo 'TaskBarAtTop=0' >> /home/rlval/.icewm/preferences && \
    echo 'TaskBarShowWindows=1' >> /home/rlval/.icewm/preferences && \
    echo 'TaskBarShowWindowIcons=1' >> /home/rlval/.icewm/preferences && \
    echo 'TaskBarShowWindowTitles=1' >> /home/rlval/.icewm/preferences && \
    echo 'TaskBarShowTray=1' >> /home/rlval/.icewm/preferences && \
    echo 'TaskBarShowWorkspaces=0' >> /home/rlval/.icewm/preferences && \
    mkdir -p /home/rlval/.icewm/taskbar && \
    cp /usr/local/share/rlval_logo.xpm /home/rlval/.icewm/taskbar/icewm.xpm && \
    cp /usr/local/share/rlval_logo.xpm /home/rlval/.icewm/taskbar/start.xpm && \
    cp /usr/local/share/rlval_logo.xpm /home/rlval/.icewm/taskbar/linux.xpm && \
        echo 'prog "Browser" "web-browser" firefox-esr' > /home/rlval/.icewm/toolbar && \
    echo 'prog "Files" "system-file-manager" pcmanfm' >> /home/rlval/.icewm/toolbar && \
    echo 'prog "Terminal" "utilities-terminal" xterm' >> /home/rlval/.icewm/toolbar && \
    chown -R rlval:rlval /home/rlval/.icewm

WORKDIR /workspace
RUN chown rlval:rlval /workspace

COPY rlval_logo.xpm /usr/local/share/rlval_logo.xpm
COPY rlval_wallpaper.png /usr/local/share/rlval_wallpaper.png
COPY rlval_internet_settings.py /usr/local/bin/rlval_internet_settings.py
RUN chmod +x /usr/local/bin/rlval_internet_settings.py

COPY rlval_init.sh /usr/local/bin/rlval_init.sh
RUN chmod +x /usr/local/bin/rlval_init.sh

RUN mkdir -p /home/rlval/Desktop /home/rlval/.config/pcmanfm/default/ && \
    echo -e "[Desktop Entry]\nType=Application\nName=Files\nExec=pcmanfm\nIcon=system-file-manager" > /home/rlval/Desktop/Files.desktop && \
    echo -e "[Desktop Entry]\nType=Application\nName=Notepad\nExec=mousepad\nIcon=accessories-text-editor" > /home/rlval/Desktop/Notepad.desktop && \
    echo -e "[Desktop Entry]\nType=Application\nName=Terminal\nExec=xterm -bg black -fg white -fa 'DejaVu Sans Mono' -fs 11 -title 'RLVAL Terminal' -e 'bash --rcfile ~/.bashrc'\nIcon=utilities-terminal" > /home/rlval/Desktop/Terminal.desktop && \
    echo -e "[Desktop Entry]\nType=Application\nName=Appearance\nExec=lxappearance\nIcon=preferences-desktop-theme" > /home/rlval/Desktop/Appearance.desktop && \
    echo -e "[Desktop Entry]\nType=Application\nName=Display\nExec=lxrandr\nIcon=preferences-desktop-display" > /home/rlval/Desktop/Display.desktop && \
    echo -e "[Desktop Entry]\nType=Application\nName=Internet Settings\nExec=python3 /usr/local/bin/rlval_internet_settings.py\nIcon=network-wired" > /home/rlval/Desktop/Internet.desktop && \
    echo -e "[Desktop Entry]\nType=Application\nName=Browser\nExec=firefox-esr\nIcon=web-browser" > /home/rlval/Desktop/Browser.desktop && \
    chmod +x /home/rlval/Desktop/*.desktop && \
    echo -e "[*]\nwallpaper_mode=stretch\nwallpaper_common=1\nwallpaper=/usr/local/share/rlval_wallpaper.png\ndesktop_bg=#000000\ndesktop_shadow=#000000\ndesktop_fg=#ffffff\ndesktop_font=Sans 12\nshow_wm_menu=0\nsort=mtime;ascending;\nshow_documents=0\nshow_trash=0\nshow_mounts=0" > /home/rlval/.config/pcmanfm/default/desktop-items-0.conf && \
    echo -e "export PS1='\\[\\e[32;1m\\]rlval\\[\\e[0m\\]@\\[\\e[34;1m\\]\\h\\[\\e[0m\\]:\\w\\$ '\nexport TERM=xterm-256color\nalias ls='ls --color=auto'\nalias ll='ls -la'\nclear\necho 'Welcome to RLVAL Linux!'" > /home/rlval/.bashrc && \
    chown -R rlval:rlval /home/rlval/Desktop /home/rlval/.config /home/rlval/.bashrc

USER rlval

ENV PYTHONUNBUFFERED=1
ENV DISPLAY=:99
ENV RESOLUTION=1920x1080x24

EXPOSE 5900

ENTRYPOINT ["/usr/local/bin/rlval_init.sh"]
CMD ["/bin/bash"]