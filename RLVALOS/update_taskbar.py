import sys

# Update Dockerfile
with open('RLVAL/Dockerfile', 'r') as f:
    d = f.read()

# Add TaskBarShowWorkspaces=0
if 'TaskBarShowWorkspaces=0' not in d:
    d = d.replace("echo 'TaskBarShowTray=1' >> /home/rlval/.icewm/preferences && \\",
                  "echo 'TaskBarShowTray=1' >> /home/rlval/.icewm/preferences && \\\n    echo 'TaskBarShowWorkspaces=0' >> /home/rlval/.icewm/preferences && \\")

# Add toolbar setup
toolbar_setup = """    echo 'prog "Browser" "web-browser" firefox-esr' > /home/rlval/.icewm/toolbar && \\
    echo 'prog "Files" "system-file-manager" pcmanfm' >> /home/rlval/.icewm/toolbar && \\
    echo 'prog "Terminal" "utilities-terminal" xterm' >> /home/rlval/.icewm/toolbar && \\
"""
if 'home/rlval/.icewm/toolbar' not in d:
    d = d.replace('chown -R rlval:rlval /home/rlval/.icewm', toolbar_setup + '    chown -R rlval:rlval /home/rlval/.icewm')

with open('RLVAL/Dockerfile', 'w') as f:
    f.write(d)


# Update build_iso.sh
with open('RLVAL/build_iso.sh', 'r') as f:
    i = f.read()

toolbar_setup_iso = """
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
"""

if 'TaskBarShowWorkspaces' not in i:
    i = i.replace('chmod +x /home/build/aports/scripts/rlval-overlay/etc/skel/Desktop/*.desktop',
                  'chmod +x /home/build/aports/scripts/rlval-overlay/etc/skel/Desktop/*.desktop\n' + toolbar_setup_iso)

with open('RLVAL/build_iso.sh', 'w') as f:
    f.write(i)
