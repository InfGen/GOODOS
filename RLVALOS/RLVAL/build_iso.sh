#!/bin/bash
set -e
echo "Starting RLVAL ISO Build Process..."

apk add --no-cache alpine-sdk build-base apk-tools alpine-conf
adduser -D build
echo "build ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers
addgroup build abuild
sudo -u build git clone --depth=1 https://gitlab.alpinelinux.org/alpine/aports.git /home/build/aports

cat << 'EOF' > /home/build/aports/scripts/mkimg.rlval.sh
#!/bin/sh
profile_rlval() {
    profile_standard
    title="RLVAL"
    desc="Lightweight and Easy-to-use Desktop OS"
    arch="x86_64"
    kernel_cmdline="console=tty0 console=ttyS0,115200"
    kernel_addons=""
    apks="$apks bash curl wget git jq python3 py3-tkinter nodejs networkmanager wpa_supplicant sudo util-linux xautomation mousepad pcmanfm lxappearance lxrandr feh xterm adwaita-icon-theme firefox-esr"
    local _k _a
    for _k in $kernel_flavors; do
        apks="$apks linux-$_k"
        for _a in $kernel_addons; do
            apks="$apks $_a-$_k"
        done
    done
    apks="$apks linux-firmware"
}
EOF

chmod +x /home/build/aports/scripts/mkimg.rlval.sh

mkdir -p /home/build/aports/scripts/rlval-overlay/etc/skel/Desktop /home/build/aports/scripts/rlval-overlay/etc/skel/.config/pcmanfm/default /home/build/aports/scripts/rlval-overlay/usr/local/bin

echo -e "[Desktop Entry]\nType=Application\nName=Files\nExec=pcmanfm\nIcon=system-file-manager" > /home/build/aports/scripts/rlval-overlay/etc/skel/Desktop/Files.desktop
echo -e "[Desktop Entry]\nType=Application\nName=Notepad\nExec=mousepad\nIcon=accessories-text-editor" > /home/build/aports/scripts/rlval-overlay/etc/skel/Desktop/Notepad.desktop
echo -e "[Desktop Entry]\nType=Application\nName=Terminal\nExec=xterm -bg black -fg white -fa 'DejaVu Sans Mono' -fs 11 -title 'RLVAL Terminal' -e 'bash --rcfile ~/.bashrc'\nIcon=utilities-terminal" > /home/build/aports/scripts/rlval-overlay/etc/skel/Desktop/Terminal.desktop
echo -e "[Desktop Entry]\nType=Application\nName=Appearance\nExec=lxappearance\nIcon=preferences-desktop-theme" > /home/build/aports/scripts/rlval-overlay/etc/skel/Desktop/Appearance.desktop
echo -e "[Desktop Entry]\nType=Application\nName=Display\nExec=lxrandr\nIcon=preferences-desktop-display" > /home/build/aports/scripts/rlval-overlay/etc/skel/Desktop/Display.desktop
echo -e "[Desktop Entry]\nType=Application\nName=Internet Settings\nExec=python3 /usr/local/bin/rlval_internet_settings.py\nIcon=network-wired" > /home/build/aports/scripts/rlval-overlay/etc/skel/Desktop/Internet.desktop
echo -e "[Desktop Entry]\nType=Application\nName=Browser\nExec=firefox-esr\nIcon=web-browser" > /home/build/aports/scripts/rlval-overlay/etc/skel/Desktop/Browser.desktop
chmod +x /home/build/aports/scripts/rlval-overlay/etc/skel/Desktop/*.desktop

mkdir -p /home/build/aports/scripts/rlval-overlay/etc/skel/.icewm
echo 'ShowTaskBar=1' > /home/build/aports/scripts/rlval-overlay/etc/skel/.icewm/preferences
echo 'TaskBarAtTop=0' >> /home/build/aports/scripts/rlval-overlay/etc/skel/.icewm/preferences
echo 'TaskBarShowWindows=1' >> /home/build/aports/scripts/rlval-overlay/etc/skel/.icewm/preferences
echo 'TaskBarShowWindowIcons=1' >> /home/build/aports/scripts/rlval-overlay/etc/skel/.icewm/preferences
echo 'TaskBarShowWindowTitles=1' >> /home/build/aports/scripts/rlval-overlay/etc/skel/.icewm/preferences
echo 'TaskBarShowTray=1' >> /home/build/aports/scripts/rlval-overlay/etc/skel/.icewm/preferences
echo 'TaskBarShowWorkspaces=0' >> /home/build/aports/scripts/rlval-overlay/etc/skel/.icewm/preferences

echo 'prog "Browser" "web-browser" firefox-esr' > /home/build/aports/scripts/rlval-overlay/etc/skel/.icewm/toolbar
echo 'prog "Files" "system-file-manager" pcmanfm' >> /home/build/aports/scripts/rlval-overlay/etc/skel/.icewm/toolbar
echo 'prog "Terminal" "utilities-terminal" xterm' >> /home/build/aports/scripts/rlval-overlay/etc/skel/.icewm/toolbar


echo -e "[*]\nwallpaper_mode=stretch\nwallpaper_common=1\nwallpaper=/usr/local/share/rlval_wallpaper.png\ndesktop_bg=#000000\ndesktop_shadow=#000000\ndesktop_fg=#ffffff\ndesktop_font=Sans 12\nshow_wm_menu=0\nsort=mtime;ascending;\nshow_documents=0\nshow_trash=0\nshow_mounts=0" > /home/build/aports/scripts/rlval-overlay/etc/skel/.config/pcmanfm/default/desktop-items-0.conf
echo -e "export PS1='\\[\\e[32;1m\\]rlval\\[\\e[0m\\]@\\[\\e[34;1m\\]\\h\\[\\e[0m\\]:\\w\\$ '\nexport TERM=xterm-256color\nalias ls='ls --color=auto'\nalias ll='ls -la'\nclear\necho 'Welcome to RLVAL Linux!'" > /home/build/aports/scripts/rlval-overlay/etc/skel/.bashrc

cp /workspace/RLVAL/rlval_internet_settings.py /home/build/aports/scripts/rlval-overlay/usr/local/bin/
chmod +x /home/build/aports/scripts/rlval-overlay/usr/local/bin/rlval_internet_settings.py

echo "Building the RLVAL ISO..."
sudo -u build sh -c "cd /home/build/aports/scripts && sh mkimage.sh \
    --tag v1.0-RLVAL \
    --outdir /tmp \
    --arch x86_64 \
    --repository http://dl-cdn.alpinelinux.org/alpine/edge/main \
    --repository http://dl-cdn.alpinelinux.org/alpine/edge/community \
    --profile rlval"

echo "Build complete! ISO is located at /tmp/"
ls -lh /tmp/*.iso || echo "ISO not found, check logs."
