import sys

# Update Dockerfile
with open('AIOS/Dockerfile', 'r') as f:
    d = f.read()

d = d.replace('xterm adwaita-icon-theme', 'xterm adwaita-icon-theme firefox font-noto font-noto-emoji')
browser_desktop = '    echo -e "[Desktop Entry]\\nType=Application\\nName=Browser\\nExec=firefox\\nIcon=web-browser" > /home/agent/Desktop/Browser.desktop && \\\n'
d = d.replace('chmod +x /home/agent/Desktop/*.desktop', browser_desktop + '    chmod +x /home/agent/Desktop/*.desktop')

with open('AIOS/Dockerfile', 'w') as f:
    f.write(d)

# Update build_iso.sh
with open('AIOS/build_iso.sh', 'r') as f:
    i = f.read()

i = i.replace('bash xterm adwaita-icon-theme', 'bash xterm adwaita-icon-theme firefox font-noto font-noto-emoji')
browser_desktop_iso = '    echo -e "[Desktop Entry]\\\\nType=Application\\\\nName=Browser\\\\nExec=firefox\\\\nIcon=web-browser" > /home/build/aports/scripts/aios-overlay/etc/skel/Desktop/Browser.desktop\n'
i = i.replace('    chmod +x /home/build/aports/scripts/aios-overlay/etc/skel/Desktop/*.desktop', browser_desktop_iso + '    chmod +x /home/build/aports/scripts/aios-overlay/etc/skel/Desktop/*.desktop')

with open('AIOS/build_iso.sh', 'w') as f:
    f.write(i)
