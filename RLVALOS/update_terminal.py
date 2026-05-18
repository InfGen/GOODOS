import sys

# 1. Update Dockerfile
with open('AIOS/Dockerfile', 'r') as f:
    d = f.read()

d = d.replace('Terminal.desktop', 'Command_Prompt.desktop')
d = d.replace('Name=Terminal\\nExec=xterm', 'Name=Command Prompt\\nExec=xterm -bg black -fg \\"#33ff33\\" -fa \\"DejaVu Sans Mono\\" -fs 11 -title \\"AIOS Command Prompt\\" -e \\"bash --rcfile ~/.bashrc\\"')

bashrc_cmd = r"""echo -e "export PS1='\\[\\e[32;1m\\]AIOS-Agent\\[\\e[0m\\]:\\[\\e[34;1m\\]\\w\\[\\e[0m\\]\\$ '\nexport TERM=xterm-256color\nalias ls='ls --color=auto'\nalias ll='ls -la'\nclear\necho '>> AIOS Command Prompt Initialized'\necho '>> Awaiting agentic input...'" > /home/agent/.bashrc && \
    """

d = d.replace('chown -R agent:agent /home/agent/Desktop /home/agent/.config', bashrc_cmd + 'chown -R agent:agent /home/agent/Desktop /home/agent/.config /home/agent/.bashrc')

with open('AIOS/Dockerfile', 'w') as f:
    f.write(d)

# 2. Update build_iso.sh
with open('AIOS/build_iso.sh', 'r') as f:
    i = f.read()

i = i.replace('Terminal.desktop', 'Command_Prompt.desktop')
i = i.replace('Name=Terminal\\\\nExec=xterm', 'Name=Command Prompt\\\\nExec=xterm -bg black -fg \\\\"#33ff33\\\\" -fa \\\\"DejaVu Sans Mono\\\\" -fs 11 -title \\\\"AIOS Command Prompt\\\\" -e \\\\"bash --rcfile ~/.bashrc\\\\"')

bashrc_iso = r"""echo -e "export PS1='\\\\[\\\\e[32;1m\\\\]AIOS-Agent\\\\[\\\\e[0m\\\\]:\\\\[\\\\e[34;1m\\\\]\\\\w\\\\[\\\\e[0m\\\\]\\\\$ '\\nexport TERM=xterm-256color\\nalias ls='ls --color=auto'\\nalias ll='ls -la'\\nclear\\necho '>> AIOS Command Prompt Initialized'\\necho '>> Awaiting agentic input...'" > /home/build/aports/scripts/aios-overlay/etc/skel/.bashrc
    """

i = i.replace('chmod +x /home/build/aports/scripts/aios-overlay/etc/skel/Desktop/*.desktop', bashrc_iso + 'chmod +x /home/build/aports/scripts/aios-overlay/etc/skel/Desktop/*.desktop')

with open('AIOS/build_iso.sh', 'w') as f:
    f.write(i)
