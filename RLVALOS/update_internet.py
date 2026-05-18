import sys

with open('AIOS/Dockerfile', 'r') as f:
    d = f.read()

if 'py3-tkinter' not in d:
    d = d.replace('py3-pip \\', 'py3-pip \\\n    py3-tkinter \\')

if 'aios_internet_settings.py' not in d:
    d = d.replace('COPY aios_wallpaper.png', 'COPY aios_internet_settings.py /usr/local/bin/aios_internet_settings.py\nRUN chmod +x /usr/local/bin/aios_internet_settings.py\nCOPY aios_wallpaper.png')

internet_desktop = '    echo -e "[Desktop Entry]\\nType=Application\\nName=Internet Settings\\nExec=/usr/local/bin/aios_internet_settings.py\\nIcon=network-wired\\nCategories=Settings;Network;" > /home/agent/Desktop/Internet.desktop && \\\n'
if 'Internet.desktop' not in d:
    d = d.replace('    chmod +x /home/agent/Desktop/*.desktop', internet_desktop + '    chmod +x /home/agent/Desktop/*.desktop')

with open('AIOS/Dockerfile', 'w') as f:
    f.write(d)

with open('AIOS/build_iso.sh', 'r') as f:
    i = f.read()

if 'py3-tkinter' not in i:
    i = i.replace('python3 nodejs', 'python3 py3-tkinter nodejs')

copy_script_iso = '    mkdir -p /home/build/aports/scripts/aios-overlay/usr/local/bin\n    cp /workspace/AIOS/aios_internet_settings.py /home/build/aports/scripts/aios-overlay/usr/local/bin/\n    chmod +x /home/build/aports/scripts/aios-overlay/usr/local/bin/aios_internet_settings.py\n'
if 'aios_internet_settings.py' not in i:
    i = i.replace('    mkdir -p /home/build/aports/scripts/aios-overlay/etc/skel/Desktop', copy_script_iso + '    mkdir -p /home/build/aports/scripts/aios-overlay/etc/skel/Desktop')

internet_desktop_iso = '    echo -e "[Desktop Entry]\\\\nType=Application\\\\nName=Internet Settings\\\\nExec=/usr/local/bin/aios_internet_settings.py\\\\nIcon=network-wired\\\\nCategories=Settings;Network;" > /home/build/aports/scripts/aios-overlay/etc/skel/Desktop/Internet.desktop\n'
if 'Internet.desktop' not in i:
    i = i.replace('    chmod +x /home/build/aports/scripts/aios-overlay/etc/skel/Desktop/*.desktop', internet_desktop_iso + '    chmod +x /home/build/aports/scripts/aios-overlay/etc/skel/Desktop/*.desktop')

with open('AIOS/build_iso.sh', 'w') as f:
    f.write(i)
